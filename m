From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3: 1.3.1 -> 1.3.2
Date: Sun, 06 Sep 2020 08:56:00 +0000
Message-ID: <97241.rc484042829@nixpkgs.nixlore.dev>
In-Reply-To: <97241.rc483989372@nixpkgs.nixlore.dev>
References: <97241@nixpkgs.nixlore.dev> <97241.rc483989372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97241#discussion_r484042829
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/why3/default.nix b/pkgs/applications/science/logic/why3/default.nix
> @@ -3,11 +3,11 @@
> [...]
>    pname = "why3";
> -  version = "1.3.1";
> +  version = "1.3.2";
>  
>    src = fetchurl {
> -    url = "https://gforge.inria.fr/frs/download.php/file/38291/why3-1.3.1.tar.gz";
> -    sha256 = "16zcrc60zz2j3gd3ww93z2z9x2jkxb3kr57y8i5rcgmacy7mw3bv";
> +    url = "https://gforge.inria.fr/frs/download.php/file/38366/why3-1.3.2.tar.gz";

Even better, `fetchFromGitLab` should also work:

```nix
fetchFromGitLab {
  domain = "gitlab.inria.fr";
  # The usual attributes.
};
```
