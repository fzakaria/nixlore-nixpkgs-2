From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Mon, 30 Oct 2023 20:11:07 +0000
Message-ID: <257100.rc1376750403@nixpkgs.nixlore.dev>
In-Reply-To: <257100.patch.ede5720a0dde@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.patch.ede5720a0dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1376750403
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/__flake-version-info.nix b/lib/__flake-version-info.nix

Files are internal by default, we shouldn't need underscores to indicate that.
