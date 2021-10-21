From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_coconut:_1.4.3_=E2=86=92_1.5.0?=
Date: Thu, 21 Oct 2021 09:41:31 +0000
Message-ID: <141783.rc733503075@nixpkgs.nixlore.dev>
In-Reply-To: <141783.patch.c61d6d45c9eb@nixpkgs.nixlore.dev>
References: <141783@nixpkgs.nixlore.dev> <141783.patch.c61d6d45c9eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141783#discussion_r733503075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coconut/default.nix b/pkgs/development/python-modules/coconut/default.nix
> @@ -14,34 +15,24 @@
> [...]
> -    sha256 = "1pz13vza3yy95dbylnq89fzc3mwgcqr7ds096wy25k6vxd9dp9c3";
> +    sha256 = "1gc0fwqwzn1j6mcg1f6fw832w66pbaaq9mmi0r4kw3xn5f877icz";
>    };
>  
> -  propagatedBuildInputs = [ cpyparsing pygments prompt-toolkit ipykernel mypy watchdog ];
> -
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
