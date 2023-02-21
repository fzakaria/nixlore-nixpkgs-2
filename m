From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urbit: remove old urbit; init at 1.20
Date: Tue, 21 Feb 2023 01:24:14 +0000
Message-ID: <216731.rc1112445930@nixpkgs.nixlore.dev>
In-Reply-To: <216731.r1306494644@nixpkgs.nixlore.dev>
References: <216731@nixpkgs.nixlore.dev> <216731.r1306494644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216731#discussion_r1112445930
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vere/update-bin.sh b/pkgs/misc/vere/update-bin.sh
> @@ -0,0 +1,41 @@
> [...]
> +}
> +
> +replace_sha() {
> +  sed -i "s#$1 = \"sha256-.\{44\}\"#$1 = \"$2\"#" "$NIX_DRV"
> +}
> +
> +# VERE_VER=$(curl https://bootstrap.urbit.org/vere/live/last)
> +VERE_VER="1.20"

```suggestion
VERE_VER=$(curl https://bootstrap.urbit.org/vere/live/last)
```
