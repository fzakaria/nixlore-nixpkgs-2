From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] famistudio: init at 3.3.0
Date: Tue, 28 Dec 2021 15:29:02 +0000
Message-ID: <147489.rc775960404@nixpkgs.nixlore.dev>
In-Reply-To: <147489@nixpkgs.nixlore.dev>
References: <147489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147489#discussion_r775960404
X-GitHub-Login: legendofmiracles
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

Is the distinction also made in nixpkgs by the name? I know that firefox has a -bin package, but that's because there's also a from-source one, as well as benefits when running the -bin package. 
I think we can just call it famistudio for now
