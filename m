From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Sat, 21 Jan 2023 00:04:03 +0000
Message-ID: <211615.rc1083147887@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1082843305@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1082843305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1083147887
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/printing/pappl/default.nix b/pkgs/applications/printing/pappl/default.nix
> @@ -13,23 +13,15 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-FsmR0fFb9bU9G3oUyJU1eDLcoZ6OQ2//TINlPrW6lU0=";
> +    hash = "sha256-96CC6QbtsSvjqQp7VbibvjoqR2HY0pjG4QGZDtw6ok8=";
>    };
>  
> -  patches = [
> -    (fetchpatch {

resolved in rebased commits
