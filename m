From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdeltachat: init at 1.54.0
Date: Fri, 30 Apr 2021 08:47:16 +0000
Message-ID: <121151.rc623718013@nixpkgs.nixlore.dev>
In-Reply-To: <121151.rc623495778@nixpkgs.nixlore.dev>
References: <121151@nixpkgs.nixlore.dev> <121151.rc623495778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121151#discussion_r623718013
X-GitHub-Login: dotlambda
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

Actually it's not needed at all. I don't know why I put it there.
