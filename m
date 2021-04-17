From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 17 Apr 2021 17:22:58 +0000
Message-ID: <119719.rc615280313@nixpkgs.nixlore.dev>
In-Reply-To: <119719@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r615280313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ccnet/default.nix b/pkgs/tools/networking/ccnet/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  strictDeps = true;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/haiwen/ccnet";
> +    description = "A framework for writing networked applications in C";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +    maintainers = [ ];

maintainer is required.
