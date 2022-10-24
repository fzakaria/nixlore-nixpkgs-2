From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Move most ocamlPackages to cmdLiner_1_1
Date: Mon, 24 Oct 2022 01:05:46 +0000
Message-ID: <184394.rc1002809923@nixpkgs.nixlore.dev>
In-Reply-To: <184394.patch.c71d88c41174@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev> <184394.patch.c71d88c41174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394#discussion_r1002809923
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dns/client.nix b/pkgs/development/ocaml-modules/dns/client.nix
> @@ -11,10 +11,25 @@ buildDunePackage {
>    pname = "dns-client";
>    inherit (dns) src version;
>  
> -  propagatedBuildInputs = [ cstruct fmt logs dns randomconv domain-name ipaddr

if you do reformatting prefer a tree-wide one so we can add one commit to ignore in .git-ignore-revs
