From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musikcube: 0.96.10 -> 0.97.0
Date: Sun, 10 Apr 2022 19:20:20 +0000
Message-ID: <168169.rc846830068@nixpkgs.nixlore.dev>
In-Reply-To: <168169.patch.25d086883cda@nixpkgs.nixlore.dev>
References: <168169@nixpkgs.nixlore.dev> <168169.patch.25d086883cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168169#discussion_r846830068
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musikcube/default.nix b/pkgs/applications/audio/musikcube/default.nix
> @@ -6,6 +6,7 @@
>  , fetchFromGitHub
>  , fetchpatch
>  , ffmpeg
> +, gnutls

ℹ️ Compilation failed with the following error without `gnutls` being in the `buildInputs`:

```
CMake Error: The following variables are used in this project, but they are set to NOTFOUND.
Please set them or make sure they are set and tested correctly in the CMake files:
LIBGNUTLS
    linked by target "server" in directory /tmp/nix-build-musikcube-0.97.0.drv-0/source/src/plugins/server
```
