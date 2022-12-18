From: "aaqaishtyaq" <aaqaishtyaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iay: init at 0.4.0
Date: Sun, 18 Dec 2022 13:10:39 +0000
Message-ID: <206688.rc1051597890@nixpkgs.nixlore.dev>
In-Reply-To: <206688.rc1051595178@nixpkgs.nixlore.dev>
References: <206688@nixpkgs.nixlore.dev> <206688.rc1051595178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206688#discussion_r1051597890
X-GitHub-Login: aaqaishtyaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/iay/default.nix b/pkgs/tools/misc/iay/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  cargoHash = "sha256-SMqiwM6LrXXjV4Mb2BY9WbeKKPkxiYxPyZ4aepVIAqU=";
> +
> +  meta = with lib; {
> +    description =
> +      "iay! The minimalistic, blazing-fast, and extendable prompt for bash and zsh.";
> +    homepage = "https://github.com/aaqaishtyaq/iay";
> +    license = licenses.mit;
> +    platforms = platforms.all;

Got it. Added platforms for which I have done testing.
