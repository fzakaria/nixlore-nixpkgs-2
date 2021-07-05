From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dugong: 3.7.5 -> 3.8.1
Date: Mon, 05 Jul 2021 17:58:35 +0000
Message-ID: <129036.rc664073968@nixpkgs.nixlore.dev>
In-Reply-To: <129036.rc663374021@nixpkgs.nixlore.dev>
References: <129036@nixpkgs.nixlore.dev> <129036.rc663374021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129036#discussion_r664073968
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dugong/default.nix b/pkgs/development/python-modules/dugong/default.nix
> @@ -1,14 +1,32 @@
> [...]
> -  src = fetchPypi {
> -    inherit pname version;
> -    extension = "tar.bz2";
> -    sha256 = "10vjdp21m0gzm096lgl84z184s5l9iz69ppj6acgsc125037dl6h";
> +  meta = with lib; {
> +    description = "HTTP 1.1 client designed for REST-ful APIs";
> +    homepage = "https://github.com/python-dugong/python-dugong/";
> +    license = licenses.mit;

Thanks a lot for checking. Looks like that I didn't check properly after coping the content.
