From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.noannoyance: init at unstable
Date: Sun, 17 Jan 2021 18:49:38 +0000
Message-ID: <109658.rc559222367@nixpkgs.nixlore.dev>
In-Reply-To: <109658.rc559216360@nixpkgs.nixlore.dev>
References: <109658@nixpkgs.nixlore.dev> <109658.rc559216360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109658#discussion_r559222367
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/noannoyance/default.nix b/pkgs/desktops/gnome-3/extensions/noannoyance/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    mkdir -p $out/share/gnome-shell/extensions/${uuid}
> +    cp metadata.json extension.js $out/share/gnome-shell/extensions/${uuid}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Removes the 'Window is ready' notification and puts the window into focus";
> +    homepage = "https://github.com/BjoernDaase/noannoyance";
> +    license = licenses.gpl2;

It does not specify "or later" anywhere, so I assume its gpl2Only, though I'm not an expert on licensing matters.
