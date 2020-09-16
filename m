From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: use qt515
Date: Wed, 16 Sep 2020 18:28:48 +0000
Message-ID: <97586.rc489639473@nixpkgs.nixlore.dev>
In-Reply-To: <97586.patch.d2298c703e11@nixpkgs.nixlore.dev>
References: <97586@nixpkgs.nixlore.dev> <97586.patch.d2298c703e11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97586#discussion_r489639473
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9,16 +9,13 @@
>  { pkgs
>  , stdenv
>  , python
> +, qt5

Adding arguments to `python-packages.nix` is also not the way to go.
