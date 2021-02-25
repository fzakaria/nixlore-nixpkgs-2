From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Thu, 25 Feb 2021 20:12:53 +0000
Message-ID: <101071.r598961838@nixpkgs.nixlore.dev>
In-Reply-To: <101071@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#pullrequestreview-598961838
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is huge and i am sure was a lot of work. Thank you for working on this this is something we should have but nobody has taken on the load of work yet.

I left a few comments as I feel it is hard to read the code as someone that hasn't written it.

We *must* have a test that verifies that a basic nixos system is still bootable with apparmor enabled and that all the kill logic works as expected.
