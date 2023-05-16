From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.thumbfast: init at unstable-2023-05-12
Date: Tue, 16 May 2023 01:00:45 +0000
Message-ID: <231474.rc1194491685@nixpkgs.nixlore.dev>
In-Reply-To: <231474.patch.a16f66e40758@nixpkgs.nixlore.dev>
References: <231474@nixpkgs.nixlore.dev> <231474.patch.a16f66e40758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231474#discussion_r1194491685
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/thumbfast.nix b/pkgs/applications/video/mpv/scripts/thumbfast.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  passthru.scriptName = "thumbfast.lua";
> +
> +  meta = with lib; {
> +    description = "High-performance on-the-fly thumbnailer for mpv";
> +    homepage = "https://github.com/po5/thumbfast";
> +    # no licensing information available
> +    license = licenses.unfree;

```suggestion
    license = lib.licenses.unfree; # no explicit licensing information available at this time
```

Indeed they are deciding on this.
