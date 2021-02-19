From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pragha: init at 1.3.4
Date: Fri, 19 Feb 2021 13:33:23 +0000
Message-ID: <113356.rc579187711@nixpkgs.nixlore.dev>
In-Reply-To: <113356.patch.ec37ccb39242@nixpkgs.nixlore.dev>
References: <113356@nixpkgs.nixlore.dev> <113356.patch.ec37ccb39242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113356#discussion_r579187711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pragha/default.nix b/pkgs/applications/audio/pragha/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +# , grilo, withGrilo ? false
> +# , rygel, withRygel ? true
> +}:
> +
> +assert withGlyr -> withLastfm;
> +assert withLastfm -> withCD;
> +assert withCD -> libcddb != null && libcdio != null && libcdio-paranoia != null;
> +assert withMtp -> libgudev != null;

```suggestion
```
