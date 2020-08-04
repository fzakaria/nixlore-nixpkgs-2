From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtg: init at 0.4.0 (Getting Things GNOME)
Date: Tue, 04 Aug 2020 22:56:35 +0000
Message-ID: <94686.rc465375400@nixpkgs.nixlore.dev>
In-Reply-To: <94686.patch.bca02ca6862d@nixpkgs.nixlore.dev>
References: <94686@nixpkgs.nixlore.dev> <94686.patch.bca02ca6862d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94686#discussion_r465375400
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gtg/default.nix b/pkgs/applications/office/gtg/default.nix
> @@ -0,0 +1,74 @@
> +{ stdenv
> +, fetchFromGitHub
> +, meson
> +, python3
> +, python3Packages

I would just bring in one or the other, but not both. Makes overriding easier
