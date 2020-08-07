From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Font joypixels emoji
Date: Fri, 07 Aug 2020 21:58:52 +0000
Message-ID: <94892.rc467302216@nixpkgs.nixlore.dev>
In-Reply-To: <94892.patch.5902a08028d4@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev> <94892.patch.5902a08028d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892#discussion_r467302216
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
> @@ -1,24 +1,95 @@
> [...]
> +      spdxId = "LicenseRef-JoyPixels-Free-6.0";
> +      fullName = "JoyPixels Free License Agreement 6.0";
> +      url = "https://cdn.joypixels.com/distributions/${systemTag}/license/free-license.pdf";
> +    };
> +    joypixels-license-appendix = {
> +      spdxId = "LicenseRef-JoyPixels-NixOS-Appendix";
> +      fullName = "JoyPixels ${capitalized} License Appendix";
> +      url = "https://cdn.joypixels.com/distributions/${systemTag}/appendix/joypixels-license-appendix.pdf";

That's neat that they added an appendix for us!
