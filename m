From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add option changeMaxTootChars
Date: Sat, 13 Mar 2021 14:34:53 +0000
Message-ID: <116104.c798452096@nixpkgs.nixlore.dev>
In-Reply-To: <116104@nixpkgs.nixlore.dev>
References: <116104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116104#issuecomment-798452096
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin It adds a non-trivial patch that needs to be maintained across Mastodon releases. Just following upstream releases and matching their feature set is a huge task in itself, which isn't even finished for v3.3.0 atm.

Also what comes next? Allowing this feature in would open the door to lots of other custom changes. And there are a lot of controversial contributions in the Mastodon community, that didn't make it into upstream.

I'm strongly against supporting any features that aren't supported by upstream. This also seems to me like the community consensus for most of the modules in `nixos/`.
