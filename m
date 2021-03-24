From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpst: build as shared library, evolution: enable importing Outlook .pst data files
Date: Wed, 24 Mar 2021 03:33:02 +0000
Message-ID: <117424.rc600137469@nixpkgs.nixlore.dev>
In-Reply-To: <117424.patch.59540af4ba26@nixpkgs.nixlore.dev>
References: <117424@nixpkgs.nixlore.dev> <117424.patch.59540af4ba26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117424#discussion_r600137469
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpst/default.nix b/pkgs/development/libraries/libpst/default.nix
> @@ -25,7 +45,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.five-ten-sg.com/libpst/";
>      description = "A library to read PST (MS Outlook Personal Folders) files";
>      license = licenses.gpl2;

Looks like `gpl2Plus`: http://hg.five-ten-sg.com/libpst/file/tip/xml/libpst.in#l287
