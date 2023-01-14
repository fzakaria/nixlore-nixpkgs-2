From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mindustry:_140.4_=E2=86=92_141.2?=
Date: Sat, 14 Jan 2023 23:26:26 +0000
Message-ID: <210628.rc1070451065@nixpkgs.nixlore.dev>
In-Reply-To: <210628.patch.3fb55f326825@nixpkgs.nixlore.dev>
References: <210628@nixpkgs.nixlore.dev> <210628.patch.3fb55f326825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210628#discussion_r1070451065
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -32,20 +32,20 @@
> [...]
>    buildVersion = makeBuildVersion version;
>  
>    Mindustry = fetchFromGitHub {
>      owner = "Anuken";
>      repo = "Mindustry";
>      rev = "v${version}";
> -    sha256 = "0lfDISvC5dOd76BuPPniPf+8hXWQ/wtreNHN75k2jVA=";
> +    sha256 = "sha256-7olnyjkcT8OwokipDnLFW3rMOPljF6HvsU249SDvA3U=";

I think this should be changed to `hash` since you're using SRI, but it'll be accepted by the fetcher anyway. I can change all of them in another pr
