From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.weasyprint: fix failing build
Date: Tue, 13 Apr 2021 02:34:20 +0000
Message-ID: <119270.rc612085806@nixpkgs.nixlore.dev>
In-Reply-To: <119270.rc612078203@nixpkgs.nixlore.dev>
References: <119270@nixpkgs.nixlore.dev> <119270.rc612078203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119270#discussion_r612085806
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -45,7 +45,10 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ cairosvg pyphen cffi cssselect lxml html5lib tinycss pygobject2 ];
>  
> +  # pango.patch can be removed after next release of weasyprint, see:
> +  # https://github.com/Kozea/WeasyPrint/issues/1333#issuecomment-818062970
>    patches = [
> +    ./pango.patch

Changed.
