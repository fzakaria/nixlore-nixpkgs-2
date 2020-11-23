From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] franz: 5.5.0 -> 5.6.1
Date: Mon, 23 Nov 2020 20:21:30 +0000
Message-ID: <104046.rc528972991@nixpkgs.nixlore.dev>
In-Reply-To: <104046.patch.d1fb8eaeb197@nixpkgs.nixlore.dev>
References: <104046@nixpkgs.nixlore.dev> <104046.patch.d1fb8eaeb197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104046#discussion_r528972991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/franz/generic.nix b/pkgs/applications/networking/instant-messengers/franz/generic.nix
> @@ -28,7 +28,7 @@
>  # Helper function for building a derivation for Franz and forks.
>  
>  { pname, name, version, src, meta }:
> -stdenv.mkDerivation {

Can you explain the motivation behind those changes?
