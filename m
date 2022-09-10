From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eartag: init at 0.2.1
Date: Sat, 10 Sep 2022 17:59:06 +0000
Message-ID: <190693.rc967684476@nixpkgs.nixlore.dev>
In-Reply-To: <190693.patch.ce8874a16cb9@nixpkgs.nixlore.dev>
References: <190693@nixpkgs.nixlore.dev> <190693.patch.ce8874a16cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190693#discussion_r967684476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/eartag/default.nix b/pkgs/applications/audio/eartag/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    eyeD3
> +    pillow
> +    mutagen
> +    pytaglib
> +    python_magic
> +  ];
> +
> +  format = "other";

We usually write that straight after version
