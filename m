From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_taler-exchange:_0.8.1_->_unstable-2022-07-17_an?= =?utf-8?q?d_taler-merchant:_0.8.=E2=80=A6?=
Date: Thu, 21 Jul 2022 20:11:36 +0000
Message-ID: <182139.rc927063611@nixpkgs.nixlore.dev>
In-Reply-To: <182139.patch.a79ea27f16b7@nixpkgs.nixlore.dev>
References: <182139@nixpkgs.nixlore.dev> <182139.patch.a79ea27f16b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182139#discussion_r927063611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
> @@ -1,58 +1,124 @@
> [...]
> +        merchants to receive payments without invading the customers' privacy. Of
> +        course, this applies mostly for digital goods, as the merchant does not need
> +        to know the customer's physical address.
> +      '';
> +      homepage = "https://taler.net/";
> +      license = licenses.agpl3Plus;
> +      maintainers = with maintainers; [ astro ];
> +      platforms = platforms.gnu ++ platforms.linux;

```suggestion
      platforms = platforms.linux;
```
