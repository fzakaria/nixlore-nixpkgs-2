From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freefilesync: init at 11.25
Date: Thu, 06 Oct 2022 08:20:13 +0000
Message-ID: <192078.rc988703557@nixpkgs.nixlore.dev>
In-Reply-To: <192078.rc988658472@nixpkgs.nixlore.dev>
References: <192078@nixpkgs.nixlore.dev> <192078.rc988658472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192078#discussion_r988703557
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/freefilesync/default.nix b/pkgs/applications/networking/freefilesync/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    owner = "hkneptune";
> +    repo = "FreeFileSync";
> +    rev = "v${version}";
> +    sha256 = "sha256-JV9qwBiF9kl+wc9+7lUufQVu6uiMQ6vojntxduNJ8MI=";
> +  };
> +
> +  patches = [
> +    # Patches from ROSA Linux

FreeFileSync in fact builds against [GTK 3](https://freefilesync.org/forum/viewtopic.php?t=676), and a [runtime error](https://freefilesync.org/forum/viewtopic.php?t=9444) also needs to be fixed.
