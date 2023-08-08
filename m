From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: init at 0.2.5
Date: Tue, 08 Aug 2023 08:16:26 +0000
Message-ID: <244632.c1669136050@nixpkgs.nixlore.dev>
In-Reply-To: <244632@nixpkgs.nixlore.dev>
References: <244632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244632#issuecomment-1669136050
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AMDGPU support in this program does not appear to be working. Is there anything special I need to do?

Indeed, I think we would need to add additional dependencies to the derivation for the AMD drivers to be available.
I do not really know how we could do that unfortunately.
Feel free to experiment on you side and eventually come up with a PR :)
Nvidia support might also be broken but I am not sure about that.
