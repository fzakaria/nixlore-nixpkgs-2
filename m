From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch: 1.5.0 -> 1.5.1
Date: Wed, 20 Apr 2022 14:55:18 +0000
Message-ID: <169330.rc854238302@nixpkgs.nixlore.dev>
In-Reply-To: <169330.rc853996474@nixpkgs.nixlore.dev>
References: <169330@nixpkgs.nixlore.dev> <169330.rc853996474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169330#discussion_r854238302
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/daemon.nix b/pkgs/tools/networking/opensnitch/daemon.nix
> @@ -15,13 +15,13 @@
> [...]
> +  version = "1.5.1";
>  
>    src = fetchFromGitHub {
>      owner = "evilsocket";
>      repo = "opensnitch";
> -    rev = "v${version}";
> -    sha256 = "sha256-vtD82v0VlaJtCICXduD3IxJ0xjlBuzGKLWLoCiwPX2I=";
> +    rev = "refs/tags/v${version}";

It's coming from the updateScript here: https://github.com/NixOS/nixpkgs/commit/7f5915b04801f383a3504a011601e2fb09dfedf8
