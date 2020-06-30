From: "fkautz" <fkautz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin: now builds and runs on osx
Date: Tue, 30 Jun 2020 20:12:03 +0000
Message-ID: <91882.rc447950877@nixpkgs.nixlore.dev>
In-Reply-To: <91882.rc447945848@nixpkgs.nixlore.dev>
References: <91882@nixpkgs.nixlore.dev> <91882.rc447945848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91882#discussion_r447950877
X-GitHub-Login: fkautz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
> @@ -54,6 +62,8 @@ let unwrapped = stdenv.mkDerivation rec {
>      "--disable-meanwhile"
>      "--disable-nm"
>      "--disable-tcl"
> +    "--disable-gtkspell"
> +    "--disable-vv"

Good catch, these need to be parameterized based on environment. I'll update this patch.
