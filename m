From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Seafile WebDAV extension (dependencies, package, and integration to seafile service)
Date: Sat, 06 Aug 2022 22:50:08 +0000
Message-ID: <171878.r1064351567@nixpkgs.nixlore.dev>
In-Reply-To: <171878@nixpkgs.nixlore.dev>
References: <171878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171878#pullrequestreview-1064351567
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Impressive PR for a first-time contributor! Sorry for the long wait, this is not normal. Do not be discouraged!

The diff LGTM, but i have not test-run the package.

Could you please consider adding a nixos test for this module? Something as simple as a test that pings the webdav port should be sufficient.
[here is an example](https://github.com/NixOS/nixpkgs/blob/8473365f698a94cf1729b3273e8ef778d0607a29/nixos/tests/polaris.nix#L26-L28)
