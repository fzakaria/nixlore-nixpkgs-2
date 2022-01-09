From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbrola: fix cross compilation
Date: Sun, 09 Jan 2022 22:42:43 +0000
Message-ID: <154087.rc780841300@nixpkgs.nixlore.dev>
In-Reply-To: <154087.rc780813737@nixpkgs.nixlore.dev>
References: <154087@nixpkgs.nixlore.dev> <154087.rc780813737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154087#discussion_r780841300
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mbrola/default.nix b/pkgs/applications/audio/mbrola/default.nix
> @@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
>      sha256 = "1w86gv6zs2cbr0731n49z8v6xxw0g8b0hzyv2iqb9mqcfh38l8zy";
>    };
>  
> +  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];

this.
