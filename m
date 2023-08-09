From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] miru: init at 3.11.6
Date: Wed, 09 Aug 2023 14:25:21 +0000
Message-ID: <238429.rc1288579274@nixpkgs.nixlore.dev>
In-Reply-To: <238429.patch.0259a10d7724@nixpkgs.nixlore.dev>
References: <238429@nixpkgs.nixlore.dev> <238429.patch.0259a10d7724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238429#discussion_r1288579274
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/miru/default.nix b/pkgs/applications/video/miru/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "miru";
> +  version = "3.11.6";
> +  sha256 = "0abc03c5a8cf9557309d054d2281b4267951f5d929c8ee11d4f015ed335ef2f2";
> +  description = "Bittorrent streaming software for cats. Stream anime torrents, real-time with no waiting for downloads (If xdg-open isn't working on login, try using ungoogled-chromium)";
> +  homepage = "https://github.com/ThaUnknown/miru/";
> +  license = lib.licenses.gpl3Only;
> +  filename = "linux-Miru-${version}.AppImage";
> +in

we usually don't use this pattern and instead just put everything in the definition it self.
