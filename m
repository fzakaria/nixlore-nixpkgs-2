From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Fri, 25 Feb 2022 15:58:00 +0000
Message-ID: <160782.rc814887024@nixpkgs.nixlore.dev>
In-Reply-To: <160782.rc812103485@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev> <160782.rc812103485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#discussion_r814887024
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsciter/default.nix b/pkgs/development/libraries/libsciter/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libsciter";
> +  version = "4.4.8.23-bis";
> +
> +  src = fetchurl {
> +    url = "https://github.com/c-smile/sciter-sdk/raw/9f1724a45f5a53c4d513b02ed01cdbdab08fa0e5/bin.lnx/x64/libsciter-gtk.so";

The version makes sense than, although I think a comment explaining that would be nice. Just to make it a bit easier for people to update this package in the future
