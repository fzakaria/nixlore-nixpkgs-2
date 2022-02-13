From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] python3Packages.pillow: add patches for CVE-2022-22817 (part 2) & CVE-2022-24303
Date: Sun, 13 Feb 2022 00:51:12 +0000
Message-ID: <158722.rc805221253@nixpkgs.nixlore.dev>
In-Reply-To: <158722.rc805217773@nixpkgs.nixlore.dev>
References: <158722@nixpkgs.nixlore.dev> <158722.rc805217773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158722#discussion_r805221253
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
> @@ -31,6 +31,26 @@ import ./generic.nix (rec {
> [...]
> +      name = "CVE-2022-24303.part-1.patch";
> +      url = "https://github.com/python-pillow/Pillow/commit/427221ef5f19157001bf8b1ad7cfe0b905ca8c26.patch";
> +      sha256 = "0i7sys6argz320fzyny6fzps9kwvni6i0j3wa97j04k0vigdd5rp";
> +    })
> +    (fetchpatch {
> +      name = "CVE-2022-24303.part-2.patch";
> +      url = "https://github.com/python-pillow/Pillow/commit/ca0b58521881b95e47ea49d960d13d1c3dac823d.patch";
> +      sha256 = "13f61ab6a6nnzhig0jbsnlmkzvbslpaycrc2iiqmw91glxbw57bh";

And I was just leaving a note to imply that I even looked at the patches before merging. :wink:
