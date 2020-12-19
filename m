From: "mcbeth" <mcbeth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrcodegen: init at 1.6.0
Date: Sat, 19 Dec 2020 16:25:40 +0000
Message-ID: <107199.rc546256147@nixpkgs.nixlore.dev>
In-Reply-To: <107199.rc546242764@nixpkgs.nixlore.dev>
References: <107199@nixpkgs.nixlore.dev> <107199.rc546242764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107199#discussion_r546256147
X-GitHub-Login: mcbeth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qrcodegen/default.nix b/pkgs/development/libraries/qrcodegen/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      This project aims to be the best, clearest library for generating QR Codes. My primary goals are flexible options and absolute correctness. Secondary goals are compact implementation size and good documentation comments.
> +    '';
> +
> +    homepage = "https://github.com/nayuki/QR-Code-generator";
> +
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [ mcbeth ];

Thank you, these were all quite illustrative.  Thank you.
