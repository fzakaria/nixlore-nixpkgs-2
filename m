From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytmx: 3.25 -> 3.27
Date: Thu, 07 Oct 2021 20:32:59 +0000
Message-ID: <138583.rc724512067@nixpkgs.nixlore.dev>
In-Reply-To: <138583.patch.dbfca76af06e@nixpkgs.nixlore.dev>
References: <138583@nixpkgs.nixlore.dev> <138583.patch.dbfca76af06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138583#discussion_r724512067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytmx/default.nix b/pkgs/development/python-modules/pytmx/default.nix
> @@ -5,15 +5,16 @@
> [...]
>    disabled = isPy27;
>  
>    src = fetchFromGitHub {
>      owner = "bitcraft";
>      repo = "PyTMX";
> -    rev = version;
> -    sha256 = "0v07zhvzvl2qcqhjzgfzm8hgayq38gaqcxxkyhlq9n0hlk93nm97";
> +    # Release was not tagged.

https://github.com/bitcraft/pytmx/issues/147#issuecomment-938134807
