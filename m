From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamid: init at 0.1
Date: Fri, 04 Mar 2022 10:14:07 +0000
Message-ID: <162739.rc819439587@nixpkgs.nixlore.dev>
In-Reply-To: <162739.patch.c22862a33350@nixpkgs.nixlore.dev>
References: <162739@nixpkgs.nixlore.dev> <162739.patch.c22862a33350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162739#discussion_r819439587
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ftp/kamid/default.nix b/pkgs/servers/ftp/kamid/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "kamid";
> +  version = "0.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/omar-polo/kamid/releases/download/0.1/${pname}-${version}.tar.gz";

```suggestion
    url = "https://github.com/omar-polo/kamid/releases/download/${version}/kamid-${version}.tar.gz";
```
