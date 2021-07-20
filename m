From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetPackages.Nuget: deprecate phases
Date: Tue, 20 Jul 2021 17:48:05 +0000
Message-ID: <130743.c883579148@nixpkgs.nixlore.dev>
In-Reply-To: <130743@nixpkgs.nixlore.dev>
References: <130743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130743#issuecomment-883579148
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken the nuget binary. When executing it with this change applied, the following error occurs:
```
Cannot open assembly '/nix/store/ygj3y954yi7dvgj7dahjhvg76778nyxi-Nuget-4.9.1/lib/dotnet/Nuget/nuget.exe': File does not contain a valid CIL image.
```
When reverting this commit, it executes just fine.
