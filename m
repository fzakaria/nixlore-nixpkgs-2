From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtype: 2020-09-14 -> 0.3
Date: Tue, 05 Jan 2021 21:55:56 +0000
Message-ID: <108515.rc552222745@nixpkgs.nixlore.dev>
In-Reply-To: <108515.rc552196441@nixpkgs.nixlore.dev>
References: <108515@nixpkgs.nixlore.dev> <108515.rc552196441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108515#discussion_r552222745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wtype/default.nix b/pkgs/tools/wayland/wtype/default.nix
> @@ -10,18 +11,18 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "atx";
>      repo = "wtype";
> -    rev = "74071228dea4047157ae82960a2541ecc431e4a1";
> -    sha256 = "1ncspxpnbwv1vkfmxs58q7aykjb6skaa1pg5sw5h798pss5j80rd";
> +    rev = "v${version}";
> +    sha256 = "sha256-8q2PxI3ItR4tsP/KOiSlqnuK4ZSe7OdekheolEFVmys=";

> Whoops, sorry.
> 
> Thanks! (fixed)

It does not matter if it attribute is named sha256 or hash in this case but hash is nicer.
