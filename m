From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] percona: add some tools and new versions
Date: Thu, 11 Nov 2021 14:10:42 +0000
Message-ID: <144578.rc747530811@nixpkgs.nixlore.dev>
In-Reply-To: <144578.patch.76146f3388e3@nixpkgs.nixlore.dev>
References: <144578@nixpkgs.nixlore.dev> <144578.patch.76146f3388e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144578#discussion_r747530811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/percona/8.0.nix b/pkgs/servers/sql/percona/8.0.nix
> @@ -0,0 +1,97 @@
> [...]
> +  passthru.mysqlVersion = "8.0";
> +
> +  meta = with lib; {
> +    homepage = "https://www.percona.com";
> +    description = "a free, fully compatible, enhanced, open source drop-in replacement for MySQL that provides superior performance, scalability and instrumentation";
> +    platforms = platforms.linux;
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ ];

Please add yourself to maintainers.
