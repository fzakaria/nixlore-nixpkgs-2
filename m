From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Firefox nix addon support
Date: Fri, 17 Jul 2020 08:52:05 +0000
Message-ID: <91724.c659971504@nixpkgs.nixlore.dev>
In-Reply-To: <91724@nixpkgs.nixlore.dev>
References: <91724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91724#issuecomment-659971504
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am all in, for being able to customize Firefox even more, but I have a feeling that this is more of a home-manager thing, as it would be lovely to be able to configure pr. profle, instead of globally.

Ideally, we should support these things:
1. Globally pr. machine like above
2. Pr. user (already a switch - https://bugzilla.mozilla.org/show_bug.cgi?id=1583466 )
3. Pr. profile, which would allow users to have multiple profiles, with different settings (requires patching Firefox)

I think we should try to achieve all these, with the least amount of hacks, and working WITH Firefox/Mozilla in this case.
This means by utilizing `policies.json` 100% for extensions install, etc.
