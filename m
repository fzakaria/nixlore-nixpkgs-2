From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek: init at 1.3.1
Date: Sun, 09 Apr 2023 11:20:22 +0000
Message-ID: <225175.rc1161268711@nixpkgs.nixlore.dev>
In-Reply-To: <225175.rc1160968134@nixpkgs.nixlore.dev>
References: <225175@nixpkgs.nixlore.dev> <225175.rc1160968134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225175#discussion_r1161268711
X-GitHub-Login: auroraanna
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

Yep!
