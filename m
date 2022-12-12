From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iay: init at 0.4.0
Date: Mon, 12 Dec 2022 10:13:02 +0000
Message-ID: <204936.rc1045632258@nixpkgs.nixlore.dev>
In-Reply-To: <204936.rc1045616330@nixpkgs.nixlore.dev>
References: <204936@nixpkgs.nixlore.dev> <204936.rc1045616330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204936#discussion_r1045632258
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/iay/default.nix b/pkgs/tools/misc/iay/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Minimalistic shell prompt";
> +    homepage = "https://github.com/aaqaishtyaq/iay";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ omasanori ];
> +    platforms = platforms.unix;

OK, I will remove that line. Thanks!
