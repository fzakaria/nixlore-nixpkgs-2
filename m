From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iay: init at 0.4.0
Date: Thu, 08 Dec 2022 16:31:23 +0000
Message-ID: <204936.rc1043558321@nixpkgs.nixlore.dev>
In-Reply-To: <204936.patch.40c04f518a8f@nixpkgs.nixlore.dev>
References: <204936@nixpkgs.nixlore.dev> <204936.patch.40c04f518a8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204936#discussion_r1043558321
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/iay/default.nix b/pkgs/tools/misc/iay/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  cargoSha256 = "sha256-SMqiwM6LrXXjV4Mb2BY9WbeKKPkxiYxPyZ4aepVIAqU=";
> +
> +  meta = with lib; {
> +    description = "Minimalistic shell prompt";
> +    homepage = "https://github.com/aaqaishtyaq/iay";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ omasanori ];
> +  };

I think you need to set platforms in here (https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms), or the package won't get binary substitutes.
