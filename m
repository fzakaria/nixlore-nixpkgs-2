From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpaperd: init at 0.2.0
Date: Fri, 09 Dec 2022 21:28:57 +0000
Message-ID: <205315.rc1044855754@nixpkgs.nixlore.dev>
In-Reply-To: <205315.patch.2bb6a27de825@nixpkgs.nixlore.dev>
References: <205315@nixpkgs.nixlore.dev> <205315.patch.2bb6a27de825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205315#discussion_r1044855754
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wpaperd/default.nix b/pkgs/tools/wayland/wpaperd/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      It allows the user to choose a different image for each output (aka for each monitor)
> +      just as swaybg. Moreover, a directory can be chosen and wpaperd will randomly choose
> +      an image from it. Optionally, the user can set a duration, after which the image
> +      displayed will be changed with another random one.
> +    '';
> +    homepage = "https://github.com/danyspin97/wpaperd";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.unix;

```suggestion
    platforms = platforms.linux;
```
