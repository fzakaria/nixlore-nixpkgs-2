From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nix.gc.automatic`: default to true
Date: Wed, 28 Apr 2021 13:03:42 +0000
Message-ID: <120759.c828438029@nixpkgs.nixlore.dev>
In-Reply-To: <120759@nixpkgs.nixlore.dev>
References: <120759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120759#issuecomment-828438029
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only run GC when the drive is out of space, if ever. I am sure most people do the same. Also, some users mount `/nix` onto a larger and slower external drive. I personally don't like the idea of running background tasks by default (Windows flashbacks).

GC actually shines when you start deleting previous generations. Constantly removing and re-downloading imperative tools is going to put more stress on your computer and `cache.nixos.org` in the long run.
