From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fragments: 1.5 -> 2.0.2
Date: Tue, 08 Feb 2022 20:43:05 +0000
Message-ID: <158706.rc802041541@nixpkgs.nixlore.dev>
In-Reply-To: <158706.rc802034863@nixpkgs.nixlore.dev>
References: <158706@nixpkgs.nixlore.dev> <158706.rc802034863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158706#discussion_r802041541
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
> @@ -1,76 +1,85 @@
> [...]
> +    hash = "sha256-Js1UOPIegmQ8rJSPRen1knv0ngoVZXgAHsMbsm0tLcM=";
> +  };
> +
> +  dontUseCmakeConfigure = true;
> +
>    nativeBuildInputs = [
> +    appstream-glib
> +    cmake

No, it's not needed. I added `pkg-config` after `cmake` and assumed I needed it.
