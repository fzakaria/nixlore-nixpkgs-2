From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mousai: init at 0.3.1
Date: Sun, 04 Apr 2021 20:23:36 +0000
Message-ID: <118498.rc606849643@nixpkgs.nixlore.dev>
In-Reply-To: <118498.patch.1e4829a7859c@nixpkgs.nixlore.dev>
References: <118498@nixpkgs.nixlore.dev> <118498.patch.1e4829a7859c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118498#discussion_r606849643
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mousai/default.nix b/pkgs/applications/audio/mousai/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    chmod +x build-aux/meson/postinstall.py
> +    patchShebangs build-aux/meson/postinstall.py
> +  '';
> +
> +  meta = with lib; {
> +    description = "Simple application for identifying songs";
> +    homepage = "https://github.com/SeaDve/Mousai";
> +    license = licenses.gpl3;

License is [`gpl3Plus`](https://github.com/SeaDve/Mousai/blob/ca4425e32bc47cde80854de957b3e3c2d15023a1/src/mousai.in#L7-L10).
