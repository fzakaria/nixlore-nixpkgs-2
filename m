From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: pull upstream fix for grayscale aliasing bug
Date: Sat, 06 Aug 2022 09:16:25 +0000
Message-ID: <185394.c1207180667@nixpkgs.nixlore.dev>
In-Reply-To: <185394@nixpkgs.nixlore.dev>
References: <185394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185394#issuecomment-1207180667
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora Can you give it a try? I see we have fresh enough `gimp` in `master`.

`$ nix run github:NixOS/nixpkgs/pull/185394/merge#gimp` should build and run fixed `gimp` for you. Requires building about 220 packages locally.
