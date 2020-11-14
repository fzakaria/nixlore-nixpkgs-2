From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: update deps needed by upstream
Date: Sat, 14 Nov 2020 12:14:41 +0000
Message-ID: <103461.rc523413501@nixpkgs.nixlore.dev>
In-Reply-To: <103461.rc523397786@nixpkgs.nixlore.dev>
References: <103461@nixpkgs.nixlore.dev> <103461.rc523397786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103461#discussion_r523413501
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/pcsx2/default.nix b/pkgs/misc/emulators/pcsx2/default.nix
> @@ -1,17 +1,19 @@
> [...]
> +  version = "unstable-2020-11-13";
>  
>    src = fetchFromGitHub {
>      owner = "PCSX2";
>      repo = "pcsx2";
> -    rev = "7e2ccd64e8e6049b6059141e8767037463421c33";
> -    sha256 = "0c7m74ch68p4y9xlld34a9r38kb2py6wlkg4vranc6dicxvi1b3r";
> +    fetchSubmodules = true;

pcsx2 already uses 2 submodules for other reasons so no, not really. Even if they're left unused for now they might be useful in the future.
