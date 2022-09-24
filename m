From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.8.4 -> 1.8.6
Date: Sat, 24 Sep 2022 13:38:29 +0000
Message-ID: <192766.rc979246885@nixpkgs.nixlore.dev>
In-Reply-To: <192766.patch.c157920cf366@nixpkgs.nixlore.dev>
References: <192766@nixpkgs.nixlore.dev> <192766.patch.c157920cf366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192766#discussion_r979246885
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -58,6 +58,7 @@ let
>    python = python3.withPackages (p: with p; [
>      pygobject3
>      setuptools
> +    markdown

We should probably patch out the markdown check like we did previously.
