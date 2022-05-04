From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] meson: 0.61.2 -> 0.63.0
Date: Wed, 04 May 2022 15:56:17 +0000
Message-ID: <171069.rc865006528@nixpkgs.nixlore.dev>
In-Reply-To: <171069.rc862409806@nixpkgs.nixlore.dev>
References: <171069@nixpkgs.nixlore.dev> <171069.rc862409806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171069#discussion_r865006528
X-GitHub-Login: r-burns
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

Thanks, I must have botched a rebase there. Removed again
