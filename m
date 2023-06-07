From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitRepo: 2.32 -> 2.34.1
Date: Wed, 07 Jun 2023 18:11:09 +0000
Message-ID: <235289.rc1221989972@nixpkgs.nixlore.dev>
In-Reply-To: <235289.patch.ae01b8ed8d13@nixpkgs.nixlore.dev>
References: <235289@nixpkgs.nixlore.dev> <235289.patch.ae01b8ed8d13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235289#discussion_r1221989972
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-repo/default.nix b/pkgs/applications/version-management/git-repo/default.nix
> @@ -4,13 +4,13 @@
> [...]
> +  version = "2.34.1";
>  
>    src = fetchFromGitHub {
>      owner = "android";
>      repo = "tools_repo";
>      rev = "v${version}";
> -    sha256 = "sha256-WY77F4culQ1y8UDIhI117AHBL5mEk40s8HpP3+5muZI=";
> +    sha256 = "sha256-jSHUtgghYI9Wgdf7RGYjVlq7iSJT612Lv5M2mq7L4EA=";

```suggestion
    hash = "sha256-jSHUtgghYI9Wgdf7RGYjVlq7iSJT612Lv5M2mq7L4EA=";
```
