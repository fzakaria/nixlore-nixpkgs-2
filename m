From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: 7.1.old -> 11.1
Date: Tue, 15 Nov 2022 20:45:45 +0000
Message-ID: <201032.rc1023242541@nixpkgs.nixlore.dev>
In-Reply-To: <201032.rc1020971053@nixpkgs.nixlore.dev>
References: <201032@nixpkgs.nixlore.dev> <201032.rc1020971053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201032#discussion_r1023242541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/apitrace/default.nix b/pkgs/applications/graphics/apitrace/default.nix
> @@ -1,27 +1,37 @@
> [...]
> -    sha256 = "11bwb0l8cr1bf9bj1s6cbmi77d5fy4qrphj9cgmcd8jpa862anp5";
> -    rev = "26966134f15d28f6b4a9a0a560017b3ba36d60bf";
> -    repo = "apitrace";
>      owner = "apitrace";
> +    repo = "apitrace";
> +    rev = version;
> +    hash = "sha256-rvC6iVWNNxH11hzQvRTo+SQi9jEUCPWGSdJmKJe9SQ0=";
> +    fetchSubmodules = true;

Maybe that would be better than trusting upstream to update those dependencies and fix CVEs?
