From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] RFC42 style knot config
Date: Sun, 09 Jul 2023 19:44:05 +0000
Message-ID: <125543.c1627807245@nixpkgs.nixlore.dev>
In-Reply-To: <125543@nixpkgs.nixlore.dev>
References: <125543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125543#issuecomment-1627807245
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, any updates on this ? How can I help ?

It seems there are two milestones:

- [ ] Handling ordering of sections
- [ ] The check-conf logic

The second point seems to me a bit not related to the PR since including keys from outside the store is also broken in the current module. I believe it isn't possible to make a full check at build-time thus I think we should remove the check.
