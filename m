From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: set groff mdoc os registers properly
Date: Sun, 19 Feb 2023 19:19:45 +0000
Message-ID: <214307.c1436070181@nixpkgs.nixlore.dev>
In-Reply-To: <214307@nixpkgs.nixlore.dev>
References: <214307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214307#issuecomment-1436070181
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say so! I'd also drop all the shenanigans from the mdoc files and just use the default OS.

If we are too bothered by it I'd make "nixos-versions" of mandoc and groff that are injected into the man viewers via the man-db/mandoc nixos modules (since we can't change it globally via a config file?).
