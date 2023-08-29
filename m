From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-glob: use buildNpmPackage
Date: Tue, 29 Aug 2023 16:31:52 +0000
Message-ID: <250077.rc1309087589@nixpkgs.nixlore.dev>
In-Reply-To: <250077.rc1308366944@nixpkgs.nixlore.dev>
References: <250077@nixpkgs.nixlore.dev> <250077.rc1308366944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250077#discussion_r1309087589
X-GitHub-Login: dotlambda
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

not anymore: https://github.com/NixOS/nixpkgs/pull/246386
