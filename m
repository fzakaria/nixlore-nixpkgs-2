From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rdkit: init at 2020.09.3
Date: Mon, 01 Feb 2021 19:19:31 +0000
Message-ID: <107268.rc568077746@nixpkgs.nixlore.dev>
In-Reply-To: <107268.patch.947ccc54ae22@nixpkgs.nixlore.dev>
References: <107268@nixpkgs.nixlore.dev> <107268.patch.947ccc54ae22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107268#discussion_r568077746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/maeparser/default.nix b/pkgs/development/libraries/maeparser/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1qzp8d58ksy88y4fx1b0x65wycslm7zxzbb8ns28gkjh12xpzhwz";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ boost zlib ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
