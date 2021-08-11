From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: 1.18 -> 1.19.2
Date: Wed, 11 Aug 2021 11:59:08 +0000
Message-ID: <111945.rc686760636@nixpkgs.nixlore.dev>
In-Reply-To: <111945.rc686317406@nixpkgs.nixlore.dev>
References: <111945@nixpkgs.nixlore.dev> <111945.rc686317406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111945#discussion_r686760636
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
> @@ -19,23 +19,14 @@ in
>  with lib;
>  stdenv.mkDerivation rec {
>    name = "${type}krb5-${version}";
> -  majorVersion = "1.18"; # remove patches below with next upgrade
> -  version = majorVersion;
> +  majorVersion = "1.19";
> +  version = "1.19.2";

Done.
