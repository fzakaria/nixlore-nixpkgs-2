From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-glob: use buildNpmPackage
Date: Tue, 29 Aug 2023 07:51:45 +0000
Message-ID: <250077.rc1308366944@nixpkgs.nixlore.dev>
In-Reply-To: <250077.r1599738157@nixpkgs.nixlore.dev>
References: <250077@nixpkgs.nixlore.dev> <250077.r1599738157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250077#discussion_r1308366944
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/glob/default.nix b/pkgs/tools/misc/glob/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  dontNpmBuild = true;
> +
> +  meta = {
> +    changelog = "https://github.com/isaacs/node-glob/blob/${src.rev}/changelog.md";
> +    description = "The most correct and second fastest glob implementation in JavaScript";
> +    homepage = "https://github.com/isaacs/node-glob";
> +    license = lib.licenses.isc;
> +    mainProgram = "glob";

if we name the package "glob", this line is unnecessary
