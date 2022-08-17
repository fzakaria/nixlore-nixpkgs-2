From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: init 7.0
Date: Wed, 17 Aug 2022 15:38:00 +0000
Message-ID: <187133.c1218178035@nixpkgs.nixlore.dev>
In-Reply-To: <187133@nixpkgs.nixlore.dev>
References: <187133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187133#issuecomment-1218178035
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wasn't sure on how to handle multi-package updates, because this also introduces dotnetCorePackages.sdk_7_0, dotnetCorePackages.runtime_7_0 and dotnetCorePackages.aspnetcore_7_0


Ah, I missed that they have different versions. I think a commit like this makes the most sense: `dotnetCorePackages.{sdk,runtime,aspnetcore}_7_0: init at {1,2,3}` where `1` `2` and `3` refer to the different packages respective versions.

Seeing how that might be a bit unclear I think it'd be best to state the versions in the commit description as well, just to communicate it a bit more directly.
