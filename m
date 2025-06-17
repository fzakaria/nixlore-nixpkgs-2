From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoTarball: Normalize the fetched files to make hashes more stable?
Date: Tue, 17 Jun 2025 06:46:44 +0000
Message-ID: <121259.c2979142357@nixpkgs.nixlore.dev>
In-Reply-To: <121259@nixpkgs.nixlore.dev>
References: <121259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121259#issuecomment-2979142357
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see why adding lock files should be a problem. Other language frameworks dump massive package indices into nixpkgs which seems to be accepted as well. If there is a discussion going on about this, could you please share the URL? Thanks.

Some years later, this topic came up again: #327064

This issue was resolved in #349360 by implementing a new fetcher that doesn't use `cargo vendor`: `fetchCargoVendor`. `fetchCargoTarball` was subsequently removed in #394012.
