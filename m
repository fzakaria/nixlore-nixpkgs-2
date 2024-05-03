From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-verify-helper: init at 5.6.0
Date: Fri, 03 May 2024 07:34:36 +0000
Message-ID: <157294.rc1588841682@nixpkgs.nixlore.dev>
In-Reply-To: <157294.patch.86102dfe36af@nixpkgs.nixlore.dev>
References: <157294@nixpkgs.nixlore.dev> <157294.patch.86102dfe36af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157294#discussion_r1588841682
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5155,6 +5155,8 @@ with pkgs;
>  
>    online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;
>  
> +  online-judge-verify-helper = python3.pkgs.callPackage ../tools/misc/online-judge-verify-helper { };
> +

```suggestion
```
this can go in pkgs/by-name nowadays
