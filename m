From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: fix cross
Date: Fri, 07 Apr 2023 07:50:19 +0000
Message-ID: <225111.rc1160515337@nixpkgs.nixlore.dev>
In-Reply-To: <225111.rc1160513337@nixpkgs.nixlore.dev>
References: <225111@nixpkgs.nixlore.dev> <225111.rc1160513337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225111#discussion_r1160515337
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
> @@ -37,17 +43,39 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/void-linux/void-packages/master/srcpkgs/notmuch/patches/0001-configure-detect-version-by-compiler-for-build.patch";
> +      hash = "sha256-Xs4hw3BPXBh8jGmx6UZsnuiosBCtjo8MWQlWAAgqKgg=";
> +    })
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/void-linux/void-packages/master/srcpkgs/notmuch/patches/0005-configure-drop-gmime-session-key-extraction-support-.patch";

f95b944252e3a1fc900a18c8eeed59e6de9b6e9a
