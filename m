From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: arithmetic fixes
Date: Tue, 17 Aug 2021 14:01:47 +0000
Message-ID: <130597.rc690402018@nixpkgs.nixlore.dev>
In-Reply-To: <130597.rc689746166@nixpkgs.nixlore.dev>
References: <130597@nixpkgs.nixlore.dev> <130597.rc689746166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130597#discussion_r690402018
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -395,7 +395,7 @@ findInputs() {
>      local -i relHostOffset

I just checked this again. I tried separating the PRs as much as possible and some of the other `-i` are taken care of in another PR. I'm going to remove that one as well though.
The original intention was to make it easier to test. But since the hydra tests are so long, they have had to be grouped anyways. Now I realise it wasn't the best strategy.
