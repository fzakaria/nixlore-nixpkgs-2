From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jigasi: init at 1.1-311-g3de47d0 + module
Date: Tue, 23 Aug 2022 14:20:51 +0000
Message-ID: <137003.rc952693136@nixpkgs.nixlore.dev>
In-Reply-To: <137003.patch.4af0df7bebd3@nixpkgs.nixlore.dev>
References: <137003@nixpkgs.nixlore.dev> <137003.patch.4af0df7bebd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137003#discussion_r952693136
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jigasi/default.nix b/pkgs/servers/jigasi/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +let
> +  pname = "jigasi";
> +  version = "1.1-231-gd792d0f";
> +  arch = "amd64";
> +  src = fetchurl {
> +    url = "https://download.jitsi.org/stable/${pname}_${version}-1_${arch}.deb";
> +    sha256 = "0riij1i3k33rgzs4gqjffvcrx18a1dmz825nzk85xpsh972z0a4n";

```suggestion
  pname = "jigasi";
  version = "1.1-265-g4049f97";

  src = fetchurl {
    url = "https://download.jitsi.org/stable/jigasi_${version}-1_all.deb";
    sha256 = "ZFSvjSXYBUpbEc4IDm6ccdy4CF2F5dPqvzLH1H9CwzY=";
```
Update jigasi to the latest stable version.
