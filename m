From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync-v3: init at 3.2.4.40856
Date: Thu, 24 Dec 2020 21:56:59 +0000
Message-ID: <107478.rc548754070@nixpkgs.nixlore.dev>
In-Reply-To: <107478.rc548187782@nixpkgs.nixlore.dev>
References: <107478@nixpkgs.nixlore.dev> <107478.rc548187782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107478#discussion_r548754070
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/insync/v3.nix b/pkgs/applications/networking/insync/v3.nix
> @@ -0,0 +1,77 @@
> [...]
> +, glib
> +, libxcb
> +, libGL
> +, nss
> +, libthai
> +, wayland
> +, alsaLib
> +, qt5

OK - but this package may be sensitive to the particular version of qt since it's a binary distribution.
