From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-glob: use buildNpmPackage
Date: Thu, 31 Aug 2023 15:15:23 +0000
Message-ID: <250077.rc1311794018@nixpkgs.nixlore.dev>
In-Reply-To: <250077.rc1308366944@nixpkgs.nixlore.dev>
References: <250077@nixpkgs.nixlore.dev> <250077.rc1308366944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250077#discussion_r1311794018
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

Wow, looks like I have a few patches to submit then
