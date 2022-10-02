From: "brendanreis" <brendanreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exact-audio-copy: init at 1.6.0
Date: Sun, 02 Oct 2022 13:27:36 +0000
Message-ID: <194019.rc985239954@nixpkgs.nixlore.dev>
In-Reply-To: <194019.rc985229956@nixpkgs.nixlore.dev>
References: <194019@nixpkgs.nixlore.dev> <194019.rc985229956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194019#discussion_r985239954
X-GitHub-Login: brendanreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/exact-audio-copy/default.nix b/pkgs/applications/audio/exact-audio-copy/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +, use64 ? false
> +}:
> +
> +let
> +  pname = "exact-audio-copy";
> +
> +  eac_exe = fetchurl {
> +    url = "http://www.exactaudiocopy.de/eac-1.6.exe";

Yeah, my intention was to keep this in sync as much as possible, only diverging by a Z in X.Y.Z if the package definition itself needs to be updated. Is this reasonable? I'm new to packaging in general and I was having a hard time finding clear conventions.
