From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 10 Feb 2023 23:42:30 +0000
Message-ID: <211615.rc1103386175@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1103305173@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1103305173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1103386175
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/printing/pappl/default.nix b/pkgs/applications/printing/pappl/default.nix
> @@ -13,23 +12,18 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "pappl";
> -  version = "1.1.0";
> +
> +  # Also update the meta.changelog entry if you change the version
> +  # (it changes for every release)

resolved in rebased commits
