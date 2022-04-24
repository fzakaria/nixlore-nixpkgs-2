From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subnetcalc: init at 2.4.19
Date: Sun, 24 Apr 2022 17:20:46 +0000
Message-ID: <170104.rc857155985@nixpkgs.nixlore.dev>
In-Reply-To: <170104.rc857153798@nixpkgs.nixlore.dev>
References: <170104@nixpkgs.nixlore.dev> <170104.rc857153798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170104#discussion_r857155985
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/subnetcalc/default.nix b/pkgs/tools/networking/subnetcalc/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +      it prints the addresses in binary format for better understandability.
> +      Furthermore, it prints useful information on specific address types (e.g.
> +      type, scope, interface ID, etc.).
> +    '';
> +    homepage = "https://www.uni-due.de/~be0001/subnetcalc/";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ atila ];
> +    platform = with platforms; [ linux darwin ];

Also, unless there is a specific reason, use `platforms.unix` instead.
