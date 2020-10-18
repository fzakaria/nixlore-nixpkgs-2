From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.Theano: set NIX_ENFORCE_PURITY=0 for invocation of wrapped compiler
Date: Sun, 18 Oct 2020 10:23:45 +0000
Message-ID: <99516.c711147093@nixpkgs.nixlore.dev>
In-Reply-To: <99516@nixpkgs.nixlore.dev>
References: <99516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99516#issuecomment-711147093
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still causing problems on 20.09 because it lacks #97597 (and its predecessor), and I think it's probably too significant a change to introduce to 20.09 at this stage.

_However_ I have figured out a workaround I can use for 20.09, which I'm about to open a PR for shortly. (edit: this is #100955)

Certainly this PR can be closed.
