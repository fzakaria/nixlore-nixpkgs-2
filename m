From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdeltachat: init at 1.54.0
Date: Thu, 29 Apr 2021 23:45:30 +0000
Message-ID: <121151.rc623495778@nixpkgs.nixlore.dev>
In-Reply-To: <121151.patch.5d8f586b3321@nixpkgs.nixlore.dev>
References: <121151@nixpkgs.nixlore.dev> <121151.patch.5d8f586b3321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121151#discussion_r623495778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeltachat/default.nix b/pkgs/development/libraries/libdeltachat/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ] ++ (with rustPlatform; [
> +    cargoSetupHook
> +    rust.cargo
> +    rust.rustc
> +  ]);
> +
> +  buildInputs = [
> +    openssl.dev

Isn't this done automatically?
