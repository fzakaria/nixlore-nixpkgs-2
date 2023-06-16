From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stratovirt: init at 2.2.0
Date: Fri, 16 Jun 2023 08:40:42 +0000
Message-ID: <238022.rc1231963072@nixpkgs.nixlore.dev>
In-Reply-To: <238022.patch.74da3d736ca7@nixpkgs.nixlore.dev>
References: <238022@nixpkgs.nixlore.dev> <238022.patch.74da3d736ca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238022#discussion_r1231963072
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -759,6 +759,12 @@ in mkLicense lset) ({
>      fullName = "Microsoft Public License";
>    };
>  
> +  mulan-psl2 = {
> +    spdxId = "MulanPSL-2.0";
> +    fullName = "Mulan Permissive Software License, Version 2";
> +    url = "http://license.coscl.org.cn/MulanPSL2";

```suggestion
    url = "https://license.coscl.org.cn/MulanPSL2";
```
