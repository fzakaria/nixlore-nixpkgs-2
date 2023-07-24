From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-zmq: init at 1.1.0
Date: Mon, 24 Jul 2023 12:12:53 +0000
Message-ID: <244775.c1647794878@nixpkgs.nixlore.dev>
In-Reply-To: <244775@nixpkgs.nixlore.dev>
References: <244775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244775#issuecomment-1647794878
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I definitely don't see why "syntactic sugar"-ness should be a great proxy for "amenable to automation"-ness.

I did not know that nix.dev had become officially blessed, so thanks for the clarification.

I have no doubt that the proposed best practice is a great idea! But that doesn't really change the objection. What good is it for new PRs to avoid relatively innocuous uses of `with`, so that an experimental new language (Nickel) is easier to write, if the elimination of `with` doesn't eventually happen tree-wide in Nixpkgs anyway?

Anyway, I've made the changes, thanks for working through this with me :)
