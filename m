From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: make systemd optional, add `pkgs.beam_minimal`
Date: Sat, 11 Sep 2021 13:35:15 +0000
Message-ID: <137376.rc706613947@nixpkgs.nixlore.dev>
In-Reply-To: <137376.rc706613202@nixpkgs.nixlore.dev>
References: <137376@nixpkgs.nixlore.dev> <137376.rc706613202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137376#discussion_r706613947
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
> @@ -1,4 +1,7 @@
> -{ beam, callPackage, wxGTK30, buildPackages, wxSupport ? true }:
> +{ beam, callPackage, wxGTK30, buildPackages
> +, wxSupport ? true
> +, systemdSupport ? true

oops :D
