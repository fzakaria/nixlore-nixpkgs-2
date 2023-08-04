From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] markdownlint-cli: use buildNpmPackage
Date: Fri, 04 Aug 2023 21:16:29 +0000
Message-ID: <246155.rc1284854675@nixpkgs.nixlore.dev>
In-Reply-To: <246155.patch.b26ab04e7f72@nixpkgs.nixlore.dev>
References: <246155@nixpkgs.nixlore.dev> <246155.patch.b26ab04e7f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246155#discussion_r1284854675
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/markdownlint-cli/default.nix b/pkgs/tools/text/markdownlint-cli/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  dontNpmBuild = true;
> +
> +  meta = {
> +    description = "Command line interface for MarkdownLint";
> +    homepage = "https://github.com/igorshubovych/markdownlint-cli";
> +    license = lib.licenses.mit;
> +    mainProgram = "markdownlint";
> +    maintainers = with lib.maintainers; [ ambroisie ];

@dotlambda do you want to add yourself to the maintainers list?
