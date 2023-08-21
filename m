From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.generators.toGitINI: escape string values in configuration
Date: Mon, 21 Aug 2023 11:24:09 +0000
Message-ID: <250220.rc1299979460@nixpkgs.nixlore.dev>
In-Reply-To: <250220.rc1299884071@nixpkgs.nixlore.dev>
References: <250220@nixpkgs.nixlore.dev> <250220.rc1299884071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250220#discussion_r1299979460
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix

Ah I see, probably best to keep it that way then. `${"\t"}` is fine, or you could put the expected configuration in a separate file.
