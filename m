From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Fri, 05 Mar 2021 00:54:20 +0000
Message-ID: <115121.rc587945289@nixpkgs.nixlore.dev>
In-Reply-To: <115121.patch.450a1571e495@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev> <115121.patch.450a1571e495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#discussion_r587945289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/harvid/default.nix b/pkgs/tools/video/harvid/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      harvid's intended use-case is to efficiently provide frame-accurate data
> +      and act as second level cache for rendering the video-timeline in Ardour,
> +      but it is not limited to that: it has applications for any task that
> +      requires a high-performance frame-accurate online image extraction
> +      processor.
> +    '';
> +    homepage = "http://x42.github.io/harvid";
> +    license = licenses.gpl2;

gpl2Only or gpl2Plus?
