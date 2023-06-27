From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/prometheus/exporters: add scaphandre
Date: Tue, 27 Jun 2023 17:19:47 +0000
Message-ID: <239803.rc1244097384@nixpkgs.nixlore.dev>
In-Reply-To: <239803.rc1243975194@nixpkgs.nixlore.dev>
References: <239803@nixpkgs.nixlore.dev> <239803.rc1243975194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239803#discussion_r1244097384
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
> @@ -1085,6 +1085,22 @@ let
> [...]
>      };
>  
> +    scaphandre = {
> +      exporterConfig = {
> +        enable = true;
> +      };
> +      metricProvider = {
> +        boot.kernelModules = [ "intel_rapl_common" ];

Well it produces an error but it is not what's tested, should I try to handle it?
![image](https://github.com/NixOS/nixpkgs/assets/498465/8e7732d3-2ea5-4742-8a57-1abd3a2f0261)
