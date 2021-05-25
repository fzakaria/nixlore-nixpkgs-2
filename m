From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] nginx: Fix off-by-one in DNS resolver heap write
Date: Tue, 25 May 2021 22:34:35 +0000
Message-ID: <124433.rc639251931@nixpkgs.nixlore.dev>
In-Reply-To: <124433.rc639249421@nixpkgs.nixlore.dev>
References: <124433@nixpkgs.nixlore.dev> <124433.rc639249421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124433#discussion_r639251931
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/CVE-2021-23017.patch b/pkgs/servers/http/nginx/CVE-2021-23017.patch
> @@ -0,0 +1,24 @@
> +diff --git a/src/core/ngx_resolver.c b/src/core/ngx_resolver.c

Obsolete.
