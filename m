From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: fix missing schemas
Date: Fri, 28 Oct 2022 20:30:09 +0000
Message-ID: <190960.rc1008447707@nixpkgs.nixlore.dev>
In-Reply-To: <190960.patch.e09449491576@nixpkgs.nixlore.dev>
References: <190960@nixpkgs.nixlore.dev> <190960.patch.e09449491576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190960#discussion_r1008447707
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix b/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix
> @@ -32,6 +35,18 @@ stdenv.mkDerivation rec {
>      pkg-config
>    ];
>  
> +  patches = [

We prefer having `patches` just after `src`, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
