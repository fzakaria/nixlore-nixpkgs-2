From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Wed, 15 Nov 2023 11:29:37 +0000
Message-ID: <260580.rc1394074937@nixpkgs.nixlore.dev>
In-Reply-To: <260580.rc1391412997@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.rc1391412997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1394074937
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/viber/unwrapped.nix b/pkgs/applications/networking/instant-messengers/viber/unwrapped.nix
> @@ -0,0 +1,155 @@
> [...]
> +        gst_all_1.gst-plugins-bad
> +      ];
> +    in
> +    ''
> +      dpkg-deb -x $src $out
> +      mkdir -p $out/bin
> +
> +      # Soothe nix-build "suspicions"

The comment refers to the `chmod` after that. Leftover from the original derivation, nix-build warns about permissions.
