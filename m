From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudlog: 2.4.2 -> 2.4.3
Date: Sun, 04 Jun 2023 17:12:38 +0000
Message-ID: <235670.rc1216923604@nixpkgs.nixlore.dev>
In-Reply-To: <235670.patch.4e42d8309a36@nixpkgs.nixlore.dev>
References: <235670@nixpkgs.nixlore.dev> <235670.patch.4e42d8309a36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235670#discussion_r1216923604
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/cloudlog/default.nix b/pkgs/applications/radio/cloudlog/default.nix
> @@ -8,13 +8,13 @@
> [...]
>      owner = "magicbug";
>      repo = "Cloudlog";
>      rev = version;
> -    sha256 = "sha256-btfHHrb7m6ITWe/18u2pmZiZKpKebKMThqcXFIvO/P8=";
> +    sha256 = "sha256-2L+Yp8yxhmoVh34cW1s5Xy1f0X2xUo3UP32XcAV2LsM=";
>    };
>  
>    postPath = ''

```suggestion
  postPatch = ''
```

Probably needs manual intervention.
