From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymapper: init at 2.6.2
Date: Mon, 07 Aug 2023 21:56:05 +0000
Message-ID: <247733.rc1286415241@nixpkgs.nixlore.dev>
In-Reply-To: <247733.rc1285959088@nixpkgs.nixlore.dev>
References: <247733@nixpkgs.nixlore.dev> <247733.rc1285959088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247733#discussion_r1286415241
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/keymapper/default.nix b/pkgs/tools/inputmethods/keymapper/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, libX11
> +, libusb1
> +, pkg-config
> +, udev
> +, wayland
> +}:
> +
> +stdenv.mkDerivation rec {

While I agree that this approach is more correct, I would argue this is more verbose and less readable (you have to know this entire history), and reinforces the public image of nix/nixpkgs being hard/annoying. Anyway, this PR is not to express such concerns and I have updated the PR. :)
