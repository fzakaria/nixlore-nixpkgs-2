From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] eternity-engine: 3.42.02 -> 4.02.00
Date: Mon, 19 Apr 2021 00:19:26 +0000
Message-ID: <119829.rc615481572@nixpkgs.nixlore.dev>
In-Reply-To: <119829.rc615471964@nixpkgs.nixlore.dev>
References: <119829@nixpkgs.nixlore.dev> <119829.rc615471964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119829#discussion_r615481572
X-GitHub-Login: ghost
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

What do you mean by unvendor? Am new to packaging for Nix, so I don't understand much. Do you mean creating a nixpkg for libADLMIDI?
