From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Thu, 21 Jan 2021 12:13:56 +0000
Message-ID: <109711.rc561833085@nixpkgs.nixlore.dev>
In-Reply-To: <109711.rc561594109@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.rc561594109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r561833085
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -0,0 +1,352 @@
> [...]
> +    enable = mkEnableOption ''
> +      Enable BookStack.
> +      The default admin details are "admin@admin.com" with a password of "password". You should change these details immediately after logging in for the first time.
> +      This will also enable <option>services.phpfpm</option> and <option>services.nginx</option>.
> +      Local artisan commands are run by using the command <literal>bookstack</literal>, e.g. `bookstack cache:clear`.
> +    '';
> +
> +    package = mkOption {

This is what overlays are used for. Either solution works. Whatever you think is more understandable to the user 👍
