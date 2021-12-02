From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scaleway-cli: 1.20 -> 2.4.0
Date: Thu, 02 Dec 2021 19:47:08 +0000
Message-ID: <147041.rc761415375@nixpkgs.nixlore.dev>
In-Reply-To: <147041.patch.6ecf877838fd@nixpkgs.nixlore.dev>
References: <147041@nixpkgs.nixlore.dev> <147041.patch.6ecf877838fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147041#discussion_r761415375
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/scaleway-cli/default.nix b/pkgs/tools/admin/scaleway-cli/default.nix
> @@ -1,18 +1,19 @@
> [...]
>      repo = "scaleway-cli";
>      rev = "v${version}";
> -    sha256 = "14likzp3hl04nq9nmpmh9m5zqjyspy5cyk20dkh03c1nhkd4vcnx";
> +    sha256 = "yYzcziEKPSiMvw9LWd60MkHmYFAvN7Qza6Z117NOOv0=";
>    };
>  
> +  vendorSha256 = "0V9sHi/E095txnfF8YFW5O7o0e1H3sdn3tw5LqB92tI=";
> +  doCheck = false;

Please leave a comment why you've disabled the tests. Are they broken? Are there none? That sort of thing.
