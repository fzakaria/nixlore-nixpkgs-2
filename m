From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: pass dependencies as environment variables
Date: Sat, 14 Jan 2023 17:34:40 +0000
Message-ID: <209562.c1382865942@nixpkgs.nixlore.dev>
In-Reply-To: <209562@nixpkgs.nixlore.dev>
References: <209562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209562#issuecomment-1382865942
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it an issue to create `pkgs/servers/hometown/` and put everything there, but use `mastodon.override` to define the package?

No, I think that's how I would do it myself. The thinner the override the better, so it could become a problem if we would need to e.g. store another 33K of `gemset.nix` in Nixpkgs.
