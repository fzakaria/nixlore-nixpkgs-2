From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] lxqt: 0.16.0 -> 0.17.0
Date: Fri, 16 Apr 2021 20:40:16 +0000
Message-ID: <119577.rc615111205@nixpkgs.nixlore.dev>
In-Reply-To: <119577.rc614458536@nixpkgs.nixlore.dev>
References: <119577@nixpkgs.nixlore.dev> <119577.rc614458536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119577#discussion_r615111205
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/obconf-qt/default.nix b/pkgs/desktops/lxqt/obconf-qt/default.nix
> @@ -11,6 +11,7 @@
>  , lxqt-build-tools
>  , openbox
>  , lxqtUpdateScript
> +, perl
>  }:
>  
>  mkDerivation rec {

I have added the `perl` dependence to `propagatedBuildInputs` in `lxqt-build-tools`.
