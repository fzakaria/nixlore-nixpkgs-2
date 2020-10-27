From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peaclock: init at 0.4.3
Date: Tue, 27 Oct 2020 14:00:16 +0000
Message-ID: <101231.rc512716120@nixpkgs.nixlore.dev>
In-Reply-To: <101231.rc510517470@nixpkgs.nixlore.dev>
References: <101231@nixpkgs.nixlore.dev> <101231.rc510517470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101231#discussion_r512716120
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/peaclock/default.nix b/pkgs/applications/misc/peaclock/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = version;
> +    sha256 = "1582vgslhpgbvcd7ipgf1d1razrvgpq1f93q069yr2bbk6xn8i16";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ libpthreadstubs icu ];
> +
> +  enableParallelBuilding = true;

I removed `enableParallelBuilding`. Thanks!
