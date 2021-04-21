From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.tern: init at 2.5.0
Date: Wed, 21 Apr 2021 06:34:59 +0000
Message-ID: <119995.rc617238232@nixpkgs.nixlore.dev>
In-Reply-To: <119995.patch.7cc689a6b1ab@nixpkgs.nixlore.dev>
References: <119995@nixpkgs.nixlore.dev> <119995.patch.7cc689a6b1ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119995#discussion_r617238232
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debut/default.nix b/pkgs/development/python-modules/debut/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    chardet
> +    attrs
> +  ];
> +
> +  meta = with lib; {
> +    description = "A python library to parse Debian deb822-style control and copyright files ";

```suggestion
    description = "Python library to parse Debian deb822-style control and copyright files";
```
