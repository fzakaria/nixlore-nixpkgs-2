From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvi: init at 7.3.22
Date: Fri, 05 May 2023 05:38:30 +0000
Message-ID: <230014.rc1185715257@nixpkgs.nixlore.dev>
In-Reply-To: <230014.patch.64ec522697d4@nixpkgs.nixlore.dev>
References: <230014@nixpkgs.nixlore.dev> <230014.patch.64ec522697d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230014#discussion_r1185715257
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32897,6 +32897,8 @@ with pkgs;
>  
>    opentx = libsForQt5.callPackage ../applications/misc/opentx { };
>  
> +  openvi = callPackage ../applications/editors/openvi { };

```suggestion
  openvi = darwin.apple_sdk_11_0.callPackage ../applications/editors/openvi { };
```
