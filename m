From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [tor-browser] Opening Tor Browser twice results in an error and unusable window
Date: Fri, 13 Oct 2023 09:58:38 +0000
Message-ID: <243605.c1761247691@nixpkgs.nixlore.dev>
In-Reply-To: <243605@nixpkgs.nixlore.dev>
References: <243605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243605#issuecomment-1761247691
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's intended behavior that Tor Browser cannot be started twice with the same profile, it should be possible to start it with different profiles, however.
Currently the Tor Browser package in nixpkgs hard codes the profile directory, though, so this doesn't work.

I'm looking into support for multiple profiles.
