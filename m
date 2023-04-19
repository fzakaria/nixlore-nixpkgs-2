From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add pkgs.callOverlay function
Date: Wed, 19 Apr 2023 11:05:01 +0000
Message-ID: <180557.r1391813263@nixpkgs.nixlore.dev>
In-Reply-To: <180557@nixpkgs.nixlore.dev>
References: <180557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180557#pullrequestreview-1391813263
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is too coupled to `stage.nix`. It would benefit from being implemented there instead.
With a more "higher order function" flavored solution in `stage.nix`, we can make this coherent instead of coupled.
