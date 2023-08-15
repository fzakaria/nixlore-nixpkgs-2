From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmarc-metrics-exporter: 0.9.1 -> 0.9.4
Date: Tue, 15 Aug 2023 07:00:34 +0000
Message-ID: <249135.rc1294257779@nixpkgs.nixlore.dev>
In-Reply-To: <249135.rc1294001420@nixpkgs.nixlore.dev>
References: <249135@nixpkgs.nixlore.dev> <249135.rc1294001420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249135#discussion_r1294257779
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xsdata/default.nix b/pkgs/development/python-modules/xsdata/default.nix
> @@ -48,7 +48,8 @@ buildPythonPackage rec {
>      ];
>    };
>  
> -  propagatedBuildInputs = [ setuptools typing-extensions ];
> +  buildInputs = [ setuptools ];

Heh, guess I was more tired than I thought I was, sorry. Fixed now and squashed %)
