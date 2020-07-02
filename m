From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxpmicro-mfgtools: init at 1.3.191
Date: Thu, 02 Jul 2020 06:11:26 +0000
Message-ID: <91634.rc448769457@nixpkgs.nixlore.dev>
In-Reply-To: <91634.r441375099@nixpkgs.nixlore.dev>
References: <91634@nixpkgs.nixlore.dev> <91634.r441375099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91634#discussion_r448769457
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix b/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      increased. UUU has the same usage on both Windows and Linux. It means the same
> +      script works on both OS.
> +    '';
> +    homepage = https://github.com/NXPmicro/mfgtools;
> +    license = licenses.bsd3;
> +    maintainers = [ maintainers.bmilanov ];
> +    platforms = platforms.all;
> +  };

Canonical order: `meta` comes last in `mkDerivation`.
