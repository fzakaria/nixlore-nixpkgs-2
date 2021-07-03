From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] otpclient: init at 2.4.4
Date: Sat, 03 Jul 2021 07:49:21 +0000
Message-ID: <128915.rc663333159@nixpkgs.nixlore.dev>
In-Reply-To: <128915.patch.ba0adb2bfc7c@nixpkgs.nixlore.dev>
References: <128915@nixpkgs.nixlore.dev> <128915.patch.ba0adb2bfc7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128915#discussion_r663333159
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcotp/default.nix b/pkgs/development/libraries/libcotp/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  buildInputs = [ libbaseencode libgcrypt ];
> +  nativeBuildInputs = [ cmake pkg-config ];
> +
> +  meta = with lib; {
> +    description = "C library that generates TOTP and HOTP";
> +    homepage = "https://github.com/paolostivanin/libbaseencode";

Forgot to change the homepage url when copying?
