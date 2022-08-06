From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 2.0.0 -> 2.0.6
Date: Sat, 06 Aug 2022 05:59:37 +0000
Message-ID: <182917.rc939488815@nixpkgs.nixlore.dev>
In-Reply-To: <182917.rc938640890@nixpkgs.nixlore.dev>
References: <182917@nixpkgs.nixlore.dev> <182917.rc938640890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182917#discussion_r939488815
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatbuffers/default.nix b/pkgs/development/libraries/flatbuffers/default.nix
> @@ -3,33 +3,30 @@
> [...]
> -    sha256 = "1zbf6bdpps8369r1ql00irxrp58jnalycc8jcapb8iqg654vlfz8";
> +    sha256 = "sha256-0bJ0n/5yzj6lHXLKJzHUS0Bnlmys+X7pY/3LGapVh6k=";
>    };
>  
> -  patches = [
> -    # Pull patch pending upstream inclustion for gcc-12 support:
> -    # https://github.com/google/flatbuffers/pull/6946
> -    (fetchpatch {

Damn it, I keep forgetting to check for those unused inputs because the linter doesn't show any warnings (The ALE plugin in Vim runs `nix`). There should be some kind of tool support for this.
