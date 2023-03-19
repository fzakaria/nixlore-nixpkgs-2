From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sniproxy: 0.6.0 -> 0.6.1
Date: Sun, 19 Mar 2023 23:18:35 +0000
Message-ID: <222103.rc1141492485@nixpkgs.nixlore.dev>
In-Reply-To: <222103.patch.f83d8d46cb19@nixpkgs.nixlore.dev>
References: <222103@nixpkgs.nixlore.dev> <222103.patch.f83d8d46cb19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222103#discussion_r1141492485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniproxy/default.nix b/pkgs/applications/networking/sniproxy/default.nix
> @@ -1,34 +1,24 @@
> [...]
> -    })
> -  ];
> -
>    nativeBuildInputs = [ autoreconfHook pkg-config ];
>    buildInputs = [ gettext libev pcre udns ];
>  
>    meta = with lib; {
>      inherit (src.meta) homepage;

Would be nice to be able to click on this
