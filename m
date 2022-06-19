From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: 4.0.8 -> 4.0.9
Date: Sun, 19 Jun 2022 05:21:09 +0000
Message-ID: <178183.rc901049096@nixpkgs.nixlore.dev>
In-Reply-To: <178183.rc901016960@nixpkgs.nixlore.dev>
References: <178183@nixpkgs.nixlore.dev> <178183.rc901016960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178183#discussion_r901049096
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yubikey-manager/default.nix b/pkgs/tools/misc/yubikey-manager/default.nix
> @@ -2,14 +2,14 @@
> [...]
> -  version = "4.0.8";
> +  version = "4.0.9";
>    format = "pyproject";
>  
>    src = fetchFromGitHub {
>      repo = "yubikey-manager";
> -    rev = version;
> +    rev = "refs/tags/${version}";

https://github.com/NixOS/nixpkgs/commit/7f5915b04801f383a3504a011601e2fb09dfedf8
