From: "terinjokes" <terinjokes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Prometheus: 2.30.3 -> 2.35.0
Date: Tue, 26 Apr 2022 20:32:43 +0000
Message-ID: <168706.rc859119608@nixpkgs.nixlore.dev>
In-Reply-To: <168706.patch.c6fae8bb0e34@nixpkgs.nixlore.dev>
References: <168706@nixpkgs.nixlore.dev> <168706.patch.c6fae8bb0e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168706#discussion_r859119608
X-GitHub-Login: terinjokes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
> @@ -30,131 +28,85 @@
>  }:
>  
>  let
> -  version = "2.30.3";
> +  version = "2.35.0";
>  
>    src = fetchFromGitHub {

Should be possible to move this into `buildGoModule` as it's no longer needed by other variables.
