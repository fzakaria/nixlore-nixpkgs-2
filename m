From: "hitsmaxft" <hitsmaxft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antidote: init at 1.8.6
Date: Thu, 01 Jun 2023 16:05:11 +0000
Message-ID: <234462.rc1213380045@nixpkgs.nixlore.dev>
In-Reply-To: <234462.rc1213374764@nixpkgs.nixlore.dev>
References: <234462@nixpkgs.nixlore.dev> <234462.rc1213374764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234462#discussion_r1213380045
X-GitHub-Login: hitsmaxft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/antidote/default.nix b/pkgs/shells/zsh/antidote/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A zsh plugin manager made from the ground up thinking about performance";
> +    homepage = "https://getantidote.github.io/";
> +    license = lib.licenses.mit;
> +    maintainers = with stdenv.lib.maintainers; [ hitsmaxft ];

fixed
