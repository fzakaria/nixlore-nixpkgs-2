From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia: init julia_10-bin and julia_16-bin
Date: Sun, 16 May 2021 19:02:11 +0000
Message-ID: <123188.rc633126425@nixpkgs.nixlore.dev>
In-Reply-To: <123188.patch.8949ae188a04@nixpkgs.nixlore.dev>
References: <123188@nixpkgs.nixlore.dev> <123188.patch.8949ae188a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123188#discussion_r633126425
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11113,6 +11113,13 @@ in
>    julia-stable = julia_15;

I think we should reshuffle some of these as well. In particular, I don't think it makes sense for any of the "flagship" attributes to point to `julia_15` since that one's broken.

Also I think an alias `julia_16 = julia_16-bin` would make sense.
