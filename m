From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: 3.34 -> 3.38
Date: Wed, 04 Jan 2023 08:46:39 +0000
Message-ID: <208950.rc1061249666@nixpkgs.nixlore.dev>
In-Reply-To: <208950.patch.040bf815ef15@nixpkgs.nixlore.dev>
References: <208950@nixpkgs.nixlore.dev> <208950.patch.040bf815ef15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208950#discussion_r1061249666
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seaweedfs/default.nix b/pkgs/applications/networking/seaweedfs/default.nix
> @@ -1,24 +1,24 @@
> [...]
>  
>    src = fetchFromGitHub {
> -    owner = "chrislusf";
> +    owner = "seaweedfs";
>      repo = "seaweedfs";
>      rev = version;
> -    hash = "sha256-lOCZHkLJCDvaT3CcHUBbsybdy0H6BfKKGpd/73cxcWA=";
> +    sha256 = "sha256-LYMGkv1rgUtA/TwulBhgw0w+8kbICtEgr7/K6exalxM=";

Please don't change this attribute name.
