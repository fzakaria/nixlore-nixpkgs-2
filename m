From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switcheroo-control: init at 2.3
Date: Fri, 09 Oct 2020 10:32:29 +0000
Message-ID: <95337.rc502337602@nixpkgs.nixlore.dev>
In-Reply-To: <95337.patch.2d0ccc0ec085@nixpkgs.nixlore.dev>
References: <95337@nixpkgs.nixlore.dev> <95337.patch.2d0ccc0ec085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95337#discussion_r502337602
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/switcheroo-control/default.nix b/pkgs/os-specific/linux/switcheroo-control/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    domain = "gitlab.freedesktop.org";
> +    owner = "hadess";
> +    repo = pname;
> +    rev = version;
> +  };
> +  
> +  nativeBuildInputs = [
> +    ninja meson pkg-config glib

Could you add a comment what is glib needed for? I assume something like glib-mkenums?
