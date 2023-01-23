From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-obc: init at 1.3.0
Date: Mon, 23 Jan 2023 18:38:04 +0000
Message-ID: <180711.rc1084414248@nixpkgs.nixlore.dev>
In-Reply-To: <180711.rc918942340@nixpkgs.nixlore.dev>
References: <180711@nixpkgs.nixlore.dev> <180711.rc918942340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180711#discussion_r1084414248
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/fzf-obc/default.nix b/pkgs/shells/bash/fzf-obc/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    install -m644 plugins/kill/* $out/opt/${pname}/plugins/kill
> +    install -m644 plugins/gradle/* $out/opt/${pname}/plugins/gradle
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://fzf-obc.readthedocs.io";
> +    description = "Completion script adding fzf over all know bash completion functions";
> +    license = "unknown";

Hey @SuperSandro2000, where's the guideline saying that for nixpkgs' packages, a missing license implies defaulting to unfree?
