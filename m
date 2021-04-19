From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giph: init at 1.1.1
Date: Mon, 19 Apr 2021 15:23:13 +0000
Message-ID: <119871.rc615945553@nixpkgs.nixlore.dev>
In-Reply-To: <119871.patch.3ee493146d77@nixpkgs.nixlore.dev>
References: <119871@nixpkgs.nixlore.dev> <119871.patch.3ee493146d77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119871#discussion_r615945553
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/giph/default.nix b/pkgs/applications/video/giph/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    )}
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/phisch/giph";
> +    description = "Simple gif recorder";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.legendofmiracles ];

```suggestion
    maintainers = [ maintainers.legendofmiracles ];
    platforms = platforms.linux;
```
Since the program depends on `xdotool`, I assume it will only work on Linux.
