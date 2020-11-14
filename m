From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.phonemizer: init at 2.2.1
Date: Sat, 14 Nov 2020 16:49:47 +0000
Message-ID: <103714.rc523439021@nixpkgs.nixlore.dev>
In-Reply-To: <103714.rc523438219@nixpkgs.nixlore.dev>
References: <103714@nixpkgs.nixlore.dev> <103714.rc523438219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103714#discussion_r523439021
X-GitHub-Login: mweinelt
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

<s>Yikes!</s> Copied from https://github.com/bootphon/phonemizer.

They even talk about "phones" in the issues, I'm not qualified to doubt their description.
