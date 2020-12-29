From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pure-maps: init at 2.6.0
Date: Tue, 29 Dec 2020 12:36:24 +0000
Message-ID: <107836.rc549688522@nixpkgs.nixlore.dev>
In-Reply-To: <107836.rc549502594@nixpkgs.nixlore.dev>
References: <107836@nixpkgs.nixlore.dev> <107836.rc549502594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107836#discussion_r549688522
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/s2geometry/0001-Replace-uint64-with-uint64_t-since-nothing-defines-u.patch b/pkgs/development/libraries/s2geometry/0001-Replace-uint64-with-uint64_t-since-nothing-defines-u.patch
> @@ -0,0 +1,108 @@
> +From aeb66fbe4b1bb3d4a4eb2f706db732d2ddffaf1d Mon Sep 17 00:00:00 2001

I checked. Upstream abseil-cpp has diverged to far from the vendored copy, so it can't be used as a drop-in replacement. I've reported the issue and added a comment to the nix expression with a link to the issue (https://github.com/google/s2geometry/issues/165).
