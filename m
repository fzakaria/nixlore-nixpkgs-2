From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniaudicle: init at 1.3.5.2
Date: Wed, 05 May 2021 21:31:24 +0000
Message-ID: <121337.rc626912281@nixpkgs.nixlore.dev>
In-Reply-To: <121337.patch.24d8862e70b7@nixpkgs.nixlore.dev>
References: <121337@nixpkgs.nixlore.dev> <121337.patch.24d8862e70b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121337#discussion_r626912281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/miniaudicle/default.nix b/pkgs/applications/audio/miniaudicle/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "miniaudicle";
> +  version = "1.3.5.2";
> +
> +  src = fetchurl {
> +    url = "http://audicle.cs.princeton.edu/mini/release/files/miniAudicle-${version}.tgz";

```suggestion
    url = "https://audicle.cs.princeton.edu/mini/release/files/miniAudicle-${version}.tgz";
```
