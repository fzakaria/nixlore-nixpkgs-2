From: "sinuscosinustan" <sinuscosinustan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerlab: init at version 0.32.1
Date: Thu, 13 Apr 2023 18:09:08 +0000
Message-ID: <196282.rc1165872295@nixpkgs.nixlore.dev>
In-Reply-To: <196282.patch.f2056c3861b7@nixpkgs.nixlore.dev>
References: <196282@nixpkgs.nixlore.dev> <196282.patch.f2056c3861b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196282#discussion_r1165872295
X-GitHub-Login: sinuscosinustan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/containerlab/default.nix b/pkgs/tools/virtualization/containerlab/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "srl-labs";
> +    repo = "containerlab";
> +    rev = "007da91652ca309d90ca557ebaaf49baab7bc413";
> +    sha256 = "sha256-4phBYr2gRROpvp13G3zI8Ma7nSD9usF/UcttUJJoGI4=";
> +  };
> +
> +  vendorSha256 = "sha256-DfjhFznWlfT/IZwq+XLP6b6Zb0fv4hZgvdgCKggFUnc=";
> +  subPackages = [ "." ];

No need to set subPackages to `.`
