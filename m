From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Sun, 24 May 2020 13:43:22 +0000
Message-ID: <88767.rc429638212@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429635397@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429635397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r429638212
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  buildInputs = [
> +    glib.dev
> +    gtk3.dev
> +    gnome3.gnome-desktop
> +    wayland
> +    wayland-protocols
> +    libcroco

I do not actually see it mentioned in the source code: https://source.puri.sm/search?utf8=%E2%9C%93&snippets=&scope=blobs&repository_ref=master&search=libcroco&project_id=626

Could you try removing the line in the meson file and see if it still builds?
