From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonup-rs: init 0.6.0
Date: Tue, 24 Oct 2023 19:18:33 +0000
Message-ID: <259262.rc1370710347@nixpkgs.nixlore.dev>
In-Reply-To: <259262.r1695712259@nixpkgs.nixlore.dev>
References: <259262@nixpkgs.nixlore.dev> <259262.r1695712259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259262#discussion_r1370710347
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/protonup-rs/default.nix b/pkgs/applications/misc/protonup-rs/default.nix

You have created this file, but added nothing to `pkgs/top-level/all-packages.nix`. In this state, the package simply cannot be built. You should also use `pkgs/by-name/` (https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md?plain=1#L53) for new packages.
