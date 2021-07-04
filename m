From: "jtobin" <jtobin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kjv: 2018-12-25 -> 2021-03-11
Date: Sun, 04 Jul 2021 10:31:27 +0000
Message-ID: <129227.rc663482513@nixpkgs.nixlore.dev>
In-Reply-To: <129227.patch.6461cc71c37e@nixpkgs.nixlore.dev>
References: <129227@nixpkgs.nixlore.dev> <129227.patch.6461cc71c37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129227#discussion_r663482513
X-GitHub-Login: jtobin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kjv/default.nix b/pkgs/applications/misc/kjv/default.nix
> @@ -1,43 +1,41 @@
> [...]
> +  add-apocrypha = fetchpatch {
> +    url = patchPrefix + "3f5cc5cbb7b5a94d5dd8b17a450fac4a3e162a32.patch";
> +    sha256 = "sha256-5xxeem3Fg1C0L+zp7Ks/T+3dSXLjpXcM5morLFQYk74=";
> +  };
>  
> +  add-install-target = fetchpatch {
> +    url = patchPrefix + "87cef02980e9c3450855f8f3478d354bdf7d5960.patch";
> +    sha256 = "sha256-+3uCP609+VRTDI3+PN6V/CV2APDGbqNMIrLJY1T1aS8=";

`hash =` here too?
