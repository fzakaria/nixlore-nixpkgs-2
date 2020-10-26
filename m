From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corectrl: init at 1.1.1
Date: Mon, 26 Oct 2020 01:08:39 +0000
Message-ID: <100536.rc511676728@nixpkgs.nixlore.dev>
In-Reply-To: <100536.rc505107136@nixpkgs.nixlore.dev>
References: <100536@nixpkgs.nixlore.dev> <100536.rc505107136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100536#discussion_r511676728
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/corectrl/default.nix b/pkgs/applications/misc/corectrl/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    '';
> +    licenses = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +  };
> +}
> +# TODO: remind upstream that libdrm is not detected at configure time
> +# TODO: add vulkaninfo and glxinfo to $PATH
> +# TODO: http://ix.io/2AKo

So the best way is to make something like a NixOS module, maybe?
