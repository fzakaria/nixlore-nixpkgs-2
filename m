From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: fix ui commit hash
Date: Sat, 26 Aug 2023 08:11:26 +0000
Message-ID: <250396.rc1306373189@nixpkgs.nixlore.dev>
In-Reply-To: <250396.rc1306147136@nixpkgs.nixlore.dev>
References: <250396@nixpkgs.nixlore.dev> <250396.rc1306147136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250396#discussion_r1306373189
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
> @@ -62,6 +62,7 @@ mkYarnPackage {
>    buildPhase = ''
>      # Yarn writes cache directories etc to $HOME.
>      export HOME=$PWD/yarn_home
> +    export COMMIT_HASH=${src.rev}

@n3oney let me know if the new commit solves your issue then.
