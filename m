From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternity-engine: 3.43.02 -> 4.02.00
Date: Wed, 14 Jul 2021 00:52:21 +0000
Message-ID: <129832.rc669203620@nixpkgs.nixlore.dev>
In-Reply-To: <129832.patch.0c8ba484a8a0@nixpkgs.nixlore.dev>
References: <129832@nixpkgs.nixlore.dev> <129832.patch.0c8ba484a8a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129832#discussion_r669203620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/eternity-engine/default.nix b/pkgs/games/eternity-engine/default.nix
> @@ -1,20 +1,21 @@
> [...]
> +  version = "4.02.00";
>    src = fetchFromGitHub {
>      owner = "team-eternity";
>      repo = "eternity";
>      rev = version;
> -    sha256 = "00kpq4k23hjmzjaymw3sdda7mqk8fjq6dzf7fmdal9fm7lfmj41k";
> +    sha256 = "0dlz7axbiw003bgwk2hl43w8r2bwnxhi042i1xwdiwaja0cpnf5y";
> +    fetchSubmodules = true;

Please devendor https://github.com/Wohlstand/libADLMIDI/ and add it as an extra package.
