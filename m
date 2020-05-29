From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Fri, 29 May 2020 17:28:56 +0000
Message-ID: <89175.rc432633308@nixpkgs.nixlore.dev>
In-Reply-To: <89175@nixpkgs.nixlore.dev>
References: <89175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89175#discussion_r432633308
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/ffmpeg_harvid.nix b/pkgs/applications/audio/ardour/ffmpeg_harvid.nix
> @@ -0,0 +1,26 @@
> [...]
> +stdenv.mkDerivation {
> +  name = "ffmpeg_harvid";
> +
> +  buildInputs = [ ffmpeg ];
> +
> +  phases = [ "installPhase" ];
> +
> +  installPhase = ''

```suggestion
  buildCommand = ''
```
And don't set `phases`.
