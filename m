From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u2ps: init at 1.2
Date: Mon, 14 Aug 2023 20:16:00 +0000
Message-ID: <248008.rc1293928039@nixpkgs.nixlore.dev>
In-Reply-To: <248008.patch.95a20b3f39be@nixpkgs.nixlore.dev>
References: <248008@nixpkgs.nixlore.dev> <248008.patch.95a20b3f39be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248008#discussion_r1293928039
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/u2ps/default.nix b/pkgs/tools/text/u2ps/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "u2ps";
> +  version = "1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "arsv";
> +    repo = pname;
> +    rev = version;

```suggestion
    repo = "u2ps";
    rev = finalAttrs.version;
```
