From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ramfetch: init at 1.1.0
Date: Wed, 15 Mar 2023 09:58:17 +0000
Message-ID: <221289.rc1136800890@nixpkgs.nixlore.dev>
In-Reply-To: <221289.patch.00b01da53bd9@nixpkgs.nixlore.dev>
References: <221289@nixpkgs.nixlore.dev> <221289.patch.00b01da53bd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221289#discussion_r1136800890
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ramfetch/default.nix b/pkgs/tools/misc/ramfetch/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation {
> +  name = "ramfetch";
> +  version = "v1.1.0";
> +
> +  src = fetchgit {
> +    url = "https://codeberg.org/o69mar/ramfetch.git";
> +    rev = "v1.1.0";
> +    sha256 = "sha256-XUph+rTbw5LXWRq+OSKl0EjFac+MQAx3NBu4rWdWR3w=";

Using `hash` is the preferred way nowadays.

```suggestion
    hash = "sha256-XUph+rTbw5LXWRq+OSKl0EjFac+MQAx3NBu4rWdWR3w=";
```
