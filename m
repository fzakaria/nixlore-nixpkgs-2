From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] writers: add data-centric writers
Date: Mon, 16 Oct 2023 07:34:42 +0000
Message-ID: <244835.rc1360233296@nixpkgs.nixlore.dev>
In-Reply-To: <244835.patch.504e42b559d7@nixpkgs.nixlore.dev>
References: <244835@nixpkgs.nixlore.dev> <244835.patch.504e42b559d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244835#discussion_r1360233296
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/data.nix b/pkgs/build-support/writers/data.nix

These writers appear redundant, as we already have `pkgs.formats` for these.
If we're going to keep them, should the respective formats be changed to use these writers?
