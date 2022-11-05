From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smartctl-exporter: unstable-2020-11-14 -> 0.9.0
Date: Sat, 05 Nov 2022 22:14:56 +0000
Message-ID: <199773.rc1014732818@nixpkgs.nixlore.dev>
In-Reply-To: <199773.patch.84e54ce8b6b2@nixpkgs.nixlore.dev>
References: <199773@nixpkgs.nixlore.dev> <199773.patch.84e54ce8b6b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199773#discussion_r1014732818
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/smartctl-exporter/default.nix b/pkgs/servers/monitoring/prometheus/smartctl-exporter/default.nix
> @@ -1,36 +1,17 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "prometheus-community";
>      repo = pname;
> -    rev = "e27581d56ad80340fb076d3ce22cef337ed76679";
> -    sha256 = "sha256-iWaFDjVLBIAA9zGe0utbuvmEdA3R5lge0iCh3j2JfE8=";
> +    rev = "v0.9.0";
> +    sha256 = "sha256-z8z/A3BmaOSlS6/V0bEyVaUwV96pa7HM/0jad81394Q=";

```suggestion
    hash = "sha256-z8z/A3BmaOSlS6/V0bEyVaUwV96pa7HM/0jad81394Q=";
```

I prefer using hash these days.
