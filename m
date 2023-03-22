From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Draft for overlays using flake.nix `outputs.flakeModule`
Date: Wed, 22 Mar 2023 00:07:26 +0000
Message-ID: <222155.rc1144103382@nixpkgs.nixlore.dev>
In-Reply-To: <222155.patch.2613e69a8342@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev> <222155.patch.2613e69a8342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155#discussion_r1144103382
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flakeModule.nix b/flakeModule.nix

Considering that the logic in this file is specific to the Nixpkgs part of the repo, could you move it into `pkgs/top-level`?
