From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_senpai:_unstable-2023-02-13_=E2=86=92_0.2.0?=
Date: Sun, 09 Apr 2023 20:16:33 +0000
Message-ID: <225465.rc1161335905@nixpkgs.nixlore.dev>
In-Reply-To: <225465.patch.d1b8cc69e392@nixpkgs.nixlore.dev>
References: <225465@nixpkgs.nixlore.dev> <225465.patch.d1b8cc69e392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225465#discussion_r1161335905
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/senpai/default.nix b/pkgs/applications/networking/irc/senpai/default.nix
> @@ -2,12 +2,12 @@
> [...]
>  
>    src = fetchFromSourcehut {
>      owner = "~taiite";
>      repo = "senpai";
> -    rev = "1318e784bd2bba3765aee97811a3f0053d3a6723";
> +    rev = "v${version}";
>      sha256 = "sha256-q167og8S8YbLcREZ7DVbJhjMzx4iO0WgIFkOV2IpieM=";
>    };

Please update meta.homepage to https://sr.ht/~taiite/senpai/, because the one provided below does not work.
