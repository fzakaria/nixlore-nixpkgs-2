From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Sun, 29 Nov 2020 08:36:55 +0000
Message-ID: <104658.rc532175345@nixpkgs.nixlore.dev>
In-Reply-To: <104658.rc528651952@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.rc528651952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r532175345
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  buildInputs = [
> +    fcitx5
> +    fcitx5-qt
> +    libime
> +    curl
> +    opencc
> +    qtwebkit

I've switched to use qtwebengine as qtwebkit is kinda deprecated.
