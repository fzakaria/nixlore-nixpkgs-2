From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard maintenance (Summer of Nix issue 63)
Date: Fri, 13 Aug 2021 16:09:18 +0000
Message-ID: <133763.c898569513@nixpkgs.nixlore.dev>
In-Reply-To: <133763@nixpkgs.nixlore.dev>
References: <133763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133763#issuecomment-898569513
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> 1 suggestion:
> * warning: [unclear-gpl](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md)
>   `gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.
>   Near pkgs/tools/networking/wireguard-go/default.nix:27:5:
>   ```
>      |
>   27 |     license = licenses.gpl2;
>      |     ^
>   ```

wireguard-go is MIT licensed anyway.
https://git.zx2c4.com/wireguard-go/tree/LICENSE
