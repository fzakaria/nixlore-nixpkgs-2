From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Fri, 04 Jun 2021 14:57:54 +0000
Message-ID: <125600.rc645639609@nixpkgs.nixlore.dev>
In-Reply-To: <125600.patch.ebbc0f3005e0@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev> <125600.patch.ebbc0f3005e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#discussion_r645639609
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/anbox/postmarketos-image.nix b/pkgs/os-specific/linux/anbox/postmarketos-image.nix
> @@ -0,0 +1,19 @@
> [...]
> +      sha256 = "1bgzqw4yp52a2q40dr1jlay1nh73jl5mx6wqsxvpb09xghxsng0a";
> +    };
> +    aarch64-linux = fetchurl {
> +      url = imgroot + "/android-7.1.2_r39-anbox_arm64-userdebug.img";
> +      sha256 = "0dx8mhfcjbkak982zfh65bvy35slz5jk31yl4ara50ryrxsp32nx";
> +    };
> +    x86_64-linux = fetchurl {
> +      url = imgroot + "android-7.1.2_r39-anbox_x86_64-userdebug.img";

you're missing a `/` here before the image name
