From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudatoolkit_11_7: init at 11.7.0
Date: Tue, 02 Aug 2022 01:17:11 +0000
Message-ID: <179912.rc935031093@nixpkgs.nixlore.dev>
In-Reply-To: <179912.patch.b139e331a40b@nixpkgs.nixlore.dev>
References: <179912@nixpkgs.nixlore.dev> <179912.patch.b139e331a40b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179912#discussion_r935031093
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cuda/cuda-samples/extension.nix b/pkgs/test/cuda/cuda-samples/extension.nix
> @@ -11,6 +11,7 @@ final: prev: let
>      "11.4" = "082dkk5y34wyvjgj2p5j1d00rk8xaxb9z0mhvz16bd469r1bw2qk";
>      "11.5" = "sha256-AKRZbke0K59lakhTi8dX2cR2aBuWPZkiQxyKaZTvHrI=";
>      "11.6" = "sha256-AsLNmAplfuQbXg9zt09tXAuFJ524EtTYsQuUlV1tPkE=";
> +    "11.7" = prev.lib.fakeSha256;

please open an upstream issue for tagging cuda-samples v11.7 and then link to it in a comment here, just so everyone can track why 11.7 gets special treatment here
