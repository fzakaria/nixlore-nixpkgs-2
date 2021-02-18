From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] natron: 2.1.9 -> 2.3.15
Date: Thu, 18 Feb 2021 02:02:51 +0000
Message-ID: <113314.rc578073954@nixpkgs.nixlore.dev>
In-Reply-To: <113314.rc577247047@nixpkgs.nixlore.dev>
References: <113314@nixpkgs.nixlore.dev> <113314.rc577247047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113314#discussion_r578073954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/natron/default.nix b/pkgs/applications/video/natron/default.nix
> @@ -88,9 +95,10 @@ stdenv.mkDerivation {
>    inherit version;
>    name = "natron-${version}";

Yes, please if it uses mkDerivation.
