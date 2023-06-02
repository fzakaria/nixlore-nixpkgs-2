From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_evolution:_3.48.2_=E2=86=92_3.48.3?=
Date: Fri, 02 Jun 2023 17:24:05 +0000
Message-ID: <235577.rc1214632993@nixpkgs.nixlore.dev>
In-Reply-To: <235577.rc1214579194@nixpkgs.nixlore.dev>
References: <235577@nixpkgs.nixlore.dev> <235577.rc1214579194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235577#discussion_r1214632993
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix b/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix
> @@ -44,11 +44,11 @@
>  
>  stdenv.mkDerivation rec {

I tend to do this when bumping major versions, probably will do the change for all gnome packages in GNOME 45 PR. Doing it for minor ones will make backporting annoying so I would not bother.
