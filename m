From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ossutil: 1.7.6 -> 1.7.16
Date: Sat, 20 May 2023 02:31:37 +0000
Message-ID: <232839.rc1199535088@nixpkgs.nixlore.dev>
In-Reply-To: <232839.patch.d856c35fdfbb@nixpkgs.nixlore.dev>
References: <232839@nixpkgs.nixlore.dev> <232839.patch.d856c35fdfbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232839#discussion_r1199535088
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ossutil/default.nix b/pkgs/tools/admin/ossutil/default.nix
> @@ -1,32 +1,25 @@
> [...]
>    # don't run tests as they require secret access keys that only travis has
>    doCheck = false;
>  
>    meta = with lib; {
> -    homepage = "https://github.com/aliyun/ossutil";
>      description = "A user friendly command line tool to access Alibaba Cloud OSS";
> +    homepage = "https://github.com/aliyun/ossutil";
> +    changelog = "https://github.com/aliyun/ossutil/blob/master/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/aliyun/ossutil/blob/v${version}/CHANGELOG.md";
```
