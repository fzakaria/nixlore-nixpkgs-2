From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek: init at 1.3.1
Date: Fri, 07 Apr 2023 21:14:32 +0000
Message-ID: <225175.rc1160968134@nixpkgs.nixlore.dev>
In-Reply-To: <225175.patch.afa0befcdc80@nixpkgs.nixlore.dev>
References: <225175@nixpkgs.nixlore.dev> <225175.patch.afa0befcdc80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225175#discussion_r1160968134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/sleek/default.nix b/pkgs/applications/office/sleek/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    owner = "ransome1";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-j5T4StCcHtNHEn0VycPJlX/w+F0jZYBPEgHI/n5nGiI=";
> +  };
> +
> +  electron = fetchurl {
> +    url = "https://github.com/electron/electron/releases/download/v18.3.7/electron-v18.3.7-linux-x64.zip";

Please use the electron from nixpkgs
