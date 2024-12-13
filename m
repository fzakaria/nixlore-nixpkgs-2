From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] remote-utilities-viewer: init at 1.0.12.b12
Date: Fri, 13 Dec 2024 19:06:01 +0000
Message-ID: <227157.rc1884368491@nixpkgs.nixlore.dev>
In-Reply-To: <227157.patch.5654d397a76f@nixpkgs.nixlore.dev>
References: <227157@nixpkgs.nixlore.dev> <227157.patch.5654d397a76f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227157#discussion_r1884368491
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11717,6 +11717,8 @@ with pkgs;
>  
>    remote-touchpad = callPackage ../tools/inputmethods/remote-touchpad { };
>  
> +  remote-utilities-viewer = callPackage ../applications/networking/remote/remote-utilities-viewer { };
> +

New packages have to be added in pkgs/by-name now:

```suggestion
```
