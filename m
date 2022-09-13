From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Tue, 13 Sep 2022 13:54:07 +0000
Message-ID: <189091.rc969661221@nixpkgs.nixlore.dev>
In-Reply-To: <189091.patch.80c746afb203@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev> <189091.patch.80c746afb203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#discussion_r969661221
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pano/default.nix b/pkgs/desktops/gnome/extensions/pano/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    mkdir -p "$out/share/gnome-shell/extensions/${uuid}"
> +    cp -r dist/* "$out/share/gnome-shell/extensions/${uuid}/"
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Next-gen Clipboard Manager for Gnome Shell";
> +    license = licenses.gpl2Only;

How did you determine this? I only see “GPL” in the readme badge and MIT in `package.json`. It would be nice to get clarification from the author as per https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206.
