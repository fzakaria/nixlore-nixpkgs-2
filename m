From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] otpclient: init at 2.4.4
Date: Sat, 03 Jul 2021 06:31:20 +0000
Message-ID: <128915.rc663325861@nixpkgs.nixlore.dev>
In-Reply-To: <128915.patch.8d631f1ebe10@nixpkgs.nixlore.dev>
References: <128915@nixpkgs.nixlore.dev> <128915.patch.8d631f1ebe10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128915#discussion_r663325861
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/otpclient/default.nix b/pkgs/applications/misc/otpclient/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  buildInputs = [ gtk3 jansson libgcrypt libzip libpng libcotp zbar ];
> +  nativeBuildInputs = [ cmake pkg-config wrapGAppsHook ];
> +
> +  meta = with lib; {
> +    description = "Highly secure and easy to use OTP client written in C/GTK that supports both TOTP and HOTP";
> +    homepage = "https://github.com/paolostivanin/OTPClient";
> +    license = licenses.gpl3;

Please specify gpl3Only or gpl3Plus
