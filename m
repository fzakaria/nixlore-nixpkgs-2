From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] eternity-engine: 3.42.02 -> 4.02.00
Date: Sun, 18 Apr 2021 23:23:22 +0000
Message-ID: <119829.rc615471964@nixpkgs.nixlore.dev>
In-Reply-To: <119829.patch.4c02fd540d7c@nixpkgs.nixlore.dev>
References: <119829@nixpkgs.nixlore.dev> <119829.patch.4c02fd540d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119829#discussion_r615471964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/eternity-engine/default.nix b/pkgs/games/eternity-engine/default.nix
> @@ -1,29 +1,29 @@
> [...]
> -  version = "3.42.02";
> +  version = "4.02.00";
>    src = fetchFromGitHub {
>      owner = "team-eternity";
>      repo = "eternity";
>      rev = version;
> -    sha256 = "00kpq4k23hjmzjaymw3sdda7mqk8fjq6dzf7fmdal9fm7lfmj41k";
> +    fetchSubmodules = true;

It would be great if we could unvendor https://github.com/Wohlstand/libADLMIDI/-
