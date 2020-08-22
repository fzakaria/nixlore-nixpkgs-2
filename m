From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foot: init at 1.4.4
Date: Sat, 22 Aug 2020 02:03:47 +0000
Message-ID: <95596.rc475032948@nixpkgs.nixlore.dev>
In-Reply-To: <95596.patch.18aeaaeccd80@nixpkgs.nixlore.dev>
References: <95596@nixpkgs.nixlore.dev> <95596.patch.18aeaaeccd80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95596#discussion_r475032948
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/foot/default.nix b/pkgs/applications/misc/foot/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "foot";
> +  version = "1.4.4";
> +
> +  src = fetchgit {
> +    url = "https://codeberg.org/dnkl/foot.git";
> +    rev = "${version}";

```suggestion
    rev = version;
```
