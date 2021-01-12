From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] python3Packages.paramiko: 2.7.1 -> 2.7.2, python3Packages.sshtunnel: 0.3.1 -> 0.4.0
Date: Tue, 12 Jan 2021 02:14:30 +0000
Message-ID: <109068.rc555466412@nixpkgs.nixlore.dev>
In-Reply-To: <109068.patch.22cc82691975@nixpkgs.nixlore.dev>
References: <109068@nixpkgs.nixlore.dev> <109068.patch.22cc82691975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109068#discussion_r555466412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paramiko/default.nix b/pkgs/development/python-modules/paramiko/default.nix
> @@ -14,20 +14,13 @@
> [...]
>      inherit pname version;
> -    sha256 = "920492895db8013f6cc0179293147f830b8c7b21fdfc839b6bad760c27459d9f";
> +    sha256 = "7f36f4ba2c0d81d219f4595e35f70d56cc94f9ac40a6acdf51d6ca210ce65035";
>    };
>  
> -  patches = [
> -    # fix RSA key loading with cryptography 3.1, remove >2.7.1
> -    (fetchpatch {

I think fetchpatch can be removed from inputs
