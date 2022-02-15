From: "spacelatte" <spacelatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openfortivpn: fix on darwin
Date: Tue, 15 Feb 2022 12:48:22 +0000
Message-ID: <142854.rc806795416@nixpkgs.nixlore.dev>
In-Reply-To: <142854.rc806760010@nixpkgs.nixlore.dev>
References: <142854@nixpkgs.nixlore.dev> <142854.rc806760010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142854#discussion_r806795416
X-GitHub-Login: spacelatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openfortivpn/default.nix b/pkgs/tools/networking/openfortivpn/default.nix
> @@ -1,9 +1,12 @@
> [...]
> +, ppp
> +, systemd
> +}:
>  
>  let
> -  withSystemd = stdenv.isLinux && !(systemd == null);
> +  withSystemd = stdenv.isLinux;
> +  withPpp     = stdenv.isLinux;

how can I make a such thing? can you show me an example?
