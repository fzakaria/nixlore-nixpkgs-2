From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-exporter: fix static build
Date: Sat, 30 Sep 2023 13:49:56 +0000
Message-ID: <258169.rc1341964393@nixpkgs.nixlore.dev>
In-Reply-To: <258169@nixpkgs.nixlore.dev>
References: <258169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258169#discussion_r1341964393
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/wireguard-exporter/static-build-fix.patch b/pkgs/servers/monitoring/prometheus/wireguard-exporter/static-build-fix.patch
> @@ -0,0 +1,13 @@
> [...]
> +@@ -1,8 +1,5 @@
> + # This is used in the Docker build, you might need to adjust it for local usage.
> + 
> +-[target.x86_64-unknown-linux-musl]
> +-linker = "x86_64-linux-musl-gcc"
> +-
> + [target.aarch64-unknown-linux-musl]
> + linker = "aarch64-linux-musl-gcc"

What about other platforms? Shall we just delete this file altogether.
