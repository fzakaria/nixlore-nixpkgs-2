From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] id3tool: init at 1.2a
Date: Fri, 02 Jun 2023 21:43:02 +0000
Message-ID: <157290.rc1214869228@nixpkgs.nixlore.dev>
In-Reply-To: <157290.patch.ab81ed6e634b@nixpkgs.nixlore.dev>
References: <157290@nixpkgs.nixlore.dev> <157290.patch.ab81ed6e634b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157290#discussion_r1214869228
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/id3tool/default.nix b/pkgs/applications/audio/id3tool/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "id3tool";
> +  version = "1.2a";
> +
> +  src = fetchurl {
> +    url = "http://nekohako.xware.cx/id3tool/id3tool-1.2a.tar.gz";
> +    sha256 = "eQjWbFqr4qU66AGegjT0IxSF2Avksv5yydBAE8/xyuw=";

```suggestion
    hash = "sha256-eQjWbFqr4qU66AGegjT0IxSF2Avksv5yydBAE8/xyuw=";
```
