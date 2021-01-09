From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom screen sharing on Gnome wayland
Date: Sat, 09 Jan 2021 21:49:33 +0000
Message-ID: <107233.c757372428@nixpkgs.nixlore.dev>
In-Reply-To: <107233@nixpkgs.nixlore.dev>
References: <107233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107233#issuecomment-757372428
X-GitHub-Login: davegallant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @maralorn showed me that the following allows Zoom sharing on Gnome+Wayland to work:
> 
> ```nix
>     zoom = pkgs.zoom-us.overrideAttrs (old: {
>       postFixup = old.postFixup + ''
>         wrapProgram $out/bin/zoom-us --unset XDG_SESSION_TYPE
>       '';});
> ```

This gets around the error message but there doesn't appear to be a way to share the entire screen (only single applications).
