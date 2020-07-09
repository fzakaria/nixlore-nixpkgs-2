From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Evolution with plugins
Date: Thu, 09 Jul 2020 09:01:16 +0000
Message-ID: <92775.rc452070772@nixpkgs.nixlore.dev>
In-Reply-To: <92775.patch.06c994f26448@nixpkgs.nixlore.dev>
References: <92775@nixpkgs.nixlore.dev> <92775.patch.06c994f26448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92775#discussion_r452070772
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix b/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix
> @@ -0,0 +1,48 @@
> +{ stdenv, fetchurl, cmake, gettext, intltool, pkg-config

Why this file here?
