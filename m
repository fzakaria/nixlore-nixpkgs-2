From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.regex: 2020.11.13 -> 2021.4.4
Date: Wed, 07 Apr 2021 06:26:08 +0000
Message-ID: <118522.rc608371809@nixpkgs.nixlore.dev>
In-Reply-To: <118522.rc608232104@nixpkgs.nixlore.dev>
References: <118522@nixpkgs.nixlore.dev> <118522.rc608232104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118522#discussion_r608371809
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/regex/default.nix b/pkgs/development/python-modules/regex/default.nix
> @@ -4,14 +4,21 @@
> [...]
>      sha256 = "4b8a1fb724904139149a43e172850f35aa6ea97fb0545244dc0b805e0154ed68";
> +=======
> +  version = "2021.4.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-Uro9P5uULEnX5LwQW7KFUcRAZfE5plBiq3kSvvEMmvs=";
> +>>>>>>> a8abf713a3b (python3Packages.regex: 2020.11.13 -> 2021.4.4)

Yes, it did. Thanks.
