From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modemmanager: support additional FCC unlock scripts
Date: Tue, 05 Sep 2023 15:46:23 +0000
Message-ID: <252283.c1706873885@nixpkgs.nixlore.dev>
In-Reply-To: <252283@nixpkgs.nixlore.dev>
References: <252283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252283#issuecomment-1706873885
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar poke ;-)

As written previously, I think having the user explicitly choose which unlock script to use (so the `networking.networkmanager.fccUnlockScripts = [{id = "vid:pid"; path = "…"}]` path) over the "enable all unlock scripts known route.

We could also drop the `enableBundledFccUnlockScripts` option alltogether, and explain how to add modemmanager-provided unlock scripts to the release notes. 

This is more in line with the upstream documentation, where users expliticly do symlinks for a pid:vid of their choosing, if they decide so.
