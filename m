From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antidote: init at 1.8.6
Date: Thu, 01 Jun 2023 16:01:03 +0000
Message-ID: <234462.rc1213375235@nixpkgs.nixlore.dev>
In-Reply-To: <234462.patch.ae9d6a042986@nixpkgs.nixlore.dev>
References: <234462@nixpkgs.nixlore.dev> <234462.patch.ae9d6a042986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234462#discussion_r1213375235
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/antidote/default.nix b/pkgs/shells/zsh/antidote/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  dontPatch = true;
> +  dontBuild = true;
> +  dontConfigure = true;
> +  dontFixup = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +

Why this empty line here?
