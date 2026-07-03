From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: adding advanced logs configuration
Date: Fri, 03 Jul 2026 17:21:09 +0000
Message-ID: <224654.c4878293073@nixpkgs.nixlore.dev>
In-Reply-To: <224654@nixpkgs.nixlore.dev>
References: <224654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224654#issuecomment-4878293073
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this seems like an excessive amount of code for relatively little gain to me: due to this being `listOf submodule` you can't override anything anyways (and I'm not sure if you'd need that in the first place!), so idk if that's so useful?

Especially since I'd expect most people to just copy the expression from some other place by default rather than translating it to Nix first ;-)
