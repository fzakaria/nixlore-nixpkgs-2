From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoscope: init at unstable-2022-08-01
Date: Tue, 05 Jul 2022 09:26:48 +0000
Message-ID: <180186.rc913585416@nixpkgs.nixlore.dev>
In-Reply-To: <180186.rc913499852@nixpkgs.nixlore.dev>
References: <180186@nixpkgs.nixlore.dev> <180186.rc913499852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180186#discussion_r913585416
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoscope/default.nix b/pkgs/development/tools/protoscope/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  rev = "aed2b19b38635bae50b4c1583223c2b316fec329";
> +
> +  src = fetchFromGitHub {
> +    owner = "protocolbuffers";
> +    repo = "protoscope";
> +    inherit rev;
> +    sha256 = "sha256-nGVM1v7bqv/14wcyEtBs0EZ6jcz4ODwEGn/dBSt0nh8=";
> +  };

Done
