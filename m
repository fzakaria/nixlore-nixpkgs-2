From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enkei: init at 0.9.3
Date: Mon, 08 Jan 2024 15:14:06 +0000
Message-ID: <233095.rc1444808483@nixpkgs.nixlore.dev>
In-Reply-To: <233095@nixpkgs.nixlore.dev>
References: <233095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233095#discussion_r1444808483
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/enkei/default.nix b/pkgs/tools/wayland/enkei/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    sha256 = "sha256-COU2JtiJcPRA3Jno0qLEIVgimYBWfn5Pgc1OMImsJtI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ] ++ libdeps;
> +
> +  buildInputs = [ wayland libGL glibc cairo ];

```suggestion
  buildInputs = [ wayland libGL glib cairo ];
```
