From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgcrypt: init at 1.1.1
Date: Fri, 28 May 2021 09:49:10 +0000
Message-ID: <124248.rc641421318@nixpkgs.nixlore.dev>
In-Reply-To: <124248.patch.7c9bfb3f2c2c@nixpkgs.nixlore.dev>
References: <124248@nixpkgs.nixlore.dev> <124248.patch.7c9bfb3f2c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124248#discussion_r641421318
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/imgcrypt/default.nix b/pkgs/applications/virtualization/imgcrypt/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  vendorSha256 = null;
> +  subPackages = [ "cmd/ctd-decoder" "cmd/ctr" ];
> +
> +  postFixup = ''
> +    mv $out/bin/ctr $out/bin/ctr-enc
> +  '';
> +
> +  doCheck = true;

Is a default, can be removed.
