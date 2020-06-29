From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{confuse,mediafile}: init
Date: Mon, 29 Jun 2020 21:19:54 +0000
Message-ID: <91789.rc447260496@nixpkgs.nixlore.dev>
In-Reply-To: <91789.patch.57cb68771f73@nixpkgs.nixlore.dev>
References: <91789@nixpkgs.nixlore.dev> <91789.patch.57cb68771f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91789#discussion_r447260496
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mediafile/default.nix b/pkgs/development/python-modules/mediafile/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    inherit pname version;
> +    sha256 = "14vqvv4n0d93hbz9xpazcy3k7bfz3lapicp0qamjm656bi77j6fs";
> +  };
> +
> +  propagatedBuildInputs = [
> +    pythonPackages.mutagen
> +    pythonPackages.six
> +    pythonPackages.nose

```suggestion
    mutagen
    six
    nose
```
