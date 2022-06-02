From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] famistudio: init at 3.3.0
Date: Thu, 02 Jun 2022 19:54:42 +0000
Message-ID: <147489.rc888362535@nixpkgs.nixlore.dev>
In-Reply-To: <147489.rc775960404@nixpkgs.nixlore.dev>
References: <147489@nixpkgs.nixlore.dev> <147489.rc775960404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147489#discussion_r888362535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/famistudio/bin.nix b/pkgs/applications/audio/famistudio/bin.nix
> @@ -0,0 +1,65 @@
> [...]
> +, glib
> +, gtk2
> +, mono
> +, openal
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "famistudio-bin";

```suggestion
  pname = "famistudio";
```

We now have https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md#source-provenance-sec-meta-sourceprovenance to properly do this.
