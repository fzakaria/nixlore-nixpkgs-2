From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rpiplay
Date: Fri, 30 Apr 2021 01:44:37 +0000
Message-ID: <121117.rc623530770@nixpkgs.nixlore.dev>
In-Reply-To: <121117.patch.0527101bf794@nixpkgs.nixlore.dev>
References: <121117@nixpkgs.nixlore.dev> <121117.patch.0527101bf794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121117#discussion_r623530770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rpiplay/default.nix b/pkgs/servers/rpiplay/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gst-plugins-good
> +    gst_all_1.gst-plugins-bad
> +    gst_all_1.gst-plugins-ugly
> +  ];
> +
> +  meta = with lib; {
> +    inherit (src.meta) homepage;

I would appreciate it we would hardcode the homepage to easily click on it.
