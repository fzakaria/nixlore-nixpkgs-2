From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-doc: 0.5.0 -> 0.5.1
Date: Fri, 09 Jul 2021 18:18:35 +0000
Message-ID: <129712.c877371657@nixpkgs.nixlore.dev>
In-Reply-To: <129712@nixpkgs.nixlore.dev>
References: <129712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129712#issuecomment-877371657
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * warning: [unclear-gpl](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md)
>       `lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.
>       Near pkgs/tools/package-management/nix-doc/default.nix:25:5:
>       ```
>          |
>       25 |     license = licenses.lgpl3;
>          |     ^
>       ```
Fixed.
