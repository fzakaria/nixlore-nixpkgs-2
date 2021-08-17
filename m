From: "feijoas" <feijoas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rpiplay
Date: Tue, 17 Aug 2021 09:00:33 +0000
Message-ID: <121117.rc690175750@nixpkgs.nixlore.dev>
In-Reply-To: <121117.rc623530770@nixpkgs.nixlore.dev>
References: <121117@nixpkgs.nixlore.dev> <121117.rc623530770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121117#discussion_r690175750
X-GitHub-Login: feijoas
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

done
