From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet ecosystem: fix cross compilation
Date: Mon, 13 Jun 2022 18:05:06 +0000
Message-ID: <173889.c1154222017@nixpkgs.nixlore.dev>
In-Reply-To: <173889@nixpkgs.nixlore.dev>
References: <173889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173889#issuecomment-1154222017
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The regression of jackett is new? Maybe override the variables to the old ones for that package?

The issue is the msbuild flag, which does seem to be required for other packages. I've added a flag to disable it, and added it accordingly for jackett :+1: 

And yes, this was a new regression.
