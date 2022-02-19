From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sat, 19 Feb 2022 22:46:03 +0000
Message-ID: <160960.c1046118212@nixpkgs.nixlore.dev>
In-Reply-To: <160960@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#issuecomment-1046118212
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having it self-update doesn't feel nice to me, you're missing most of the point of nix and you can't test against our deps. Since there is a fork which doesn't insist on this, what is the benefit of having a multimc package?

This could be provided as an unofficial flake/overlay somewhere instead. I don't think it's really getting any of the usual benefits of being in nixpkgs as nothing can be tested and you can't verify it will really work with the provided deps.

If this does go in, I think it should get a new attrpath `multimc-bin` in keeping with other upstream binary packages and keep the notice about the alternative polymc so that users know they can use a package that is packaged normally.
