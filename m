From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.dracula: init at unstable-2020-12-2
Date: Mon, 23 Nov 2020 15:59:45 +0000
Message-ID: <104652.rc528811724@nixpkgs.nixlore.dev>
In-Reply-To: <104652.patch.4a636081ec9a@nixpkgs.nixlore.dev>
References: <104652@nixpkgs.nixlore.dev> <104652.patch.4a636081ec9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104652#discussion_r528811724
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -127,6 +127,17 @@ in rec {
> [...]
> +    version = "1.0.1";
> +    src = fetchFromGitHub {
> +      owner = "dracula";
> +      repo = "tmux";
> +      rev = "cb1d420a6267c600a8ef0e7a3c00e2474b30ae99";
> +      sha256 = "1hz2grgq6h9lb0n33rl12qjslnky6zs4r494fcb9h08vym9z9sj0";
> +   };
> + };

Indentation here is slightly off
