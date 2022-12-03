From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rescrobbled: init at 0.4.0
Date: Sat, 03 Dec 2022 08:11:40 +0000
Message-ID: <153392.rc1038747731@nixpkgs.nixlore.dev>
In-Reply-To: <153392.patch.bd33b3a467c2@nixpkgs.nixlore.dev>
References: <153392@nixpkgs.nixlore.dev> <153392.patch.bd33b3a467c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153392#discussion_r1038747731
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/rescrobbled/default.nix b/pkgs/tools/audio/rescrobbled/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "rescrobbled";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "InputUsername";
> +    repo = "rescrobbled";
> +    rev = "v${version}";
> +    sha256 = "stz0mrXEFDGx+XLxMttb2XXR5n7cpw86USZQiUaagSw=";

nit
```suggestion
    hash = "stz0mrXEFDGx+XLxMttb2XXR5n7cpw86USZQiUaagSw=";
```
