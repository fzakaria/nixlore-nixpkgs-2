From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipgrep: 1.0 -> 1.0.1
Date: Sun, 13 Sep 2020 15:57:35 +0000
Message-ID: <97903.rc487546079@nixpkgs.nixlore.dev>
In-Reply-To: <97903.patch.af98162355cb@nixpkgs.nixlore.dev>
References: <97903@nixpkgs.nixlore.dev> <97903.patch.af98162355cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97903#discussion_r487546079
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ipgrep/default.nix b/pkgs/tools/networking/ipgrep/default.nix
> @@ -1,23 +1,25 @@
> [...]
> +  disabled = python3Packages.isPy27;
> +
>    src = fetchFromGitHub {
>      owner = "jedisct1";
>      repo = pname;
>      rev = version;
> -    sha256 = "1qaxvbqdalvz05aplhhrg7s4h7yx4clbfd50k46bgavhgcqqv8n3";
> +    hash = "sha256:02z5b5slalza27m5gyqsksrzkv0b5284dld056xbxy0cai85rf1n";

when using the `hash` attribute, the value should be of SRI format
