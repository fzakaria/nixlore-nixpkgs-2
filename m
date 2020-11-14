From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.phonemizer: init at 2.2.1
Date: Sat, 14 Nov 2020 22:20:32 +0000
Message-ID: <103714.rc523469900@nixpkgs.nixlore.dev>
In-Reply-To: <103714.rc523438219@nixpkgs.nixlore.dev>
References: <103714@nixpkgs.nixlore.dev> <103714.rc523438219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103714#discussion_r523469900
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phonemizer/default.nix b/pkgs/development/python-modules/phonemizer/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    "test_relative"
> +    "test_absolute"
> +    "test_readme_festival_syll"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/bootphon/phonemizer";
> +    description = "Simple text to phones converter for multiple languages";

The name and the stated purpose kind of hint towards phonemes, but yeah, checking that they do not indeed produce different phones of the same phoneme under different conditions would be a lot of work, so we have to believe the upstream
