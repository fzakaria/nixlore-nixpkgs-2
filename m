From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iay: init at 0.4.0
Date: Fri, 09 Dec 2022 00:12:05 +0000
Message-ID: <204936.rc1043943323@nixpkgs.nixlore.dev>
In-Reply-To: <204936.rc1043558321@nixpkgs.nixlore.dev>
References: <204936@nixpkgs.nixlore.dev> <204936.rc1043558321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204936#discussion_r1043943323
X-GitHub-Login: omasanori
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

Thank you for reviewing, @deejayem and @raphaelr ! I will address them.
