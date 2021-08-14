From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbftp: init at 1173
Date: Sat, 14 Aug 2021 23:43:20 +0000
Message-ID: <134063.rc689005226@nixpkgs.nixlore.dev>
In-Reply-To: <134063.patch.be5a10a11e8d@nixpkgs.nixlore.dev>
References: <134063@nixpkgs.nixlore.dev> <134063.patch.be5a10a11e8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134063#discussion_r689005226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cbftp/default.nix b/pkgs/tools/networking/cbftp/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "cbftp";
> +  version = "1173";
> +
> +  src = fetchurl {
> +    url = "https://cbftp.eu/${pname}-r${version}.tar.gz";

```suggestion
    url = "https://cbftp.eu/cbftp-r${version}.tar.gz";
```
