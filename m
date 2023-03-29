From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux-weather: init at unstable-2020-02-08
Date: Wed, 29 Mar 2023 12:13:57 +0000
Message-ID: <223723.rc1151842566@nixpkgs.nixlore.dev>
In-Reply-To: <223723.patch.e4ae75154e95@nixpkgs.nixlore.dev>
References: <223723@nixpkgs.nixlore.dev> <223723.patch.e4ae75154e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223723#discussion_r1151842566
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -693,6 +693,25 @@ in rec {
>      };
>    };
>  
> +  weather = mkTmuxPlugin {
> +    pluginName = "weather";
> +    version = "unstable-2023-03-29";

https://github.com/NixOS/nixpkgs/blob/master/doc/contributing/coding-conventions.chapter.md#package-naming-sec-package-naming

```suggestion
    version = "unstable-2020-02-08";
```
