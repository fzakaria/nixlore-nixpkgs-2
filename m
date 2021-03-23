From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/metricbeat: init
Date: Tue, 23 Mar 2021 17:51:36 +0000
Message-ID: <117379.rc599803486@nixpkgs.nixlore.dev>
In-Reply-To: <117379.patch.5699d027ecce@nixpkgs.nixlore.dev>
References: <117379@nixpkgs.nixlore.dev> <117379.patch.5699d027ecce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117379#discussion_r599803486
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/elk.nix b/nixos/tests/elk.nix
> @@ -203,11 +241,13 @@ in pkgs.lib.mapAttrs mkElkTest {
> [...]
>      else {
>        elasticsearch = pkgs.elasticsearch7-oss;
>        logstash      = pkgs.logstash7-oss;
>        kibana        = pkgs.kibana7-oss;
>        journalbeat   = pkgs.journalbeat7;
> -    };
> +      metricbeat    = pkgs.metricbeat7;
> +  };

The indention of this line seems to be a bit off...
