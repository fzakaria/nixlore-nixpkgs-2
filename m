From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] meson: 0.61.2 -> 0.63.0
Date: Sun, 01 May 2022 00:54:54 +0000
Message-ID: <171069.rc862409806@nixpkgs.nixlore.dev>
In-Reply-To: <171069.patch.176f8435f7d8@nixpkgs.nixlore.dev>
References: <171069@nixpkgs.nixlore.dev> <171069.patch.176f8435f7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171069#discussion_r862409806
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -10,20 +10,14 @@
> [...]
>    };
>  
>    patches = [
> -    # Upstream insists on not allowing bindir and other dir options
> -    # outside of prefix for some reason:
> -    # https://github.com/mesonbuild/meson/issues/2561
> -    # We remove the check so multiple outputs can work sanely.
> -    ./allow-dirs-outside-of-prefix.patch

The file should be removed too.
