From: "b12f" <b12f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg path of pinentry listed by nixos is not installed ...
Date: Mon, 29 Mar 2021 12:56:03 +0000
Message-ID: <97861.c809354390@nixpkgs.nixlore.dev>
In-Reply-To: <97861@nixpkgs.nixlore.dev>
References: <97861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97861#issuecomment-809354390
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone gotten gpg to work? I'm completely blocked, unable to encrypt/decrypt anything. An added problem is mentioned in https://github.com/nix-community/home-manager/pull/887, where even if pinentry would work, the `--homedir` appears to break the existing `gpg-agent` that is found anyway, and it starts a new one in the `--homedir` directory. I can't imagine all of the nix community just working around this, am I doing something wrong?
