From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: fix flaky cntr test
Date: Thu, 03 Mar 2022 06:34:03 +0000
Message-ID: <162582.c1057722934@nixpkgs.nixlore.dev>
In-Reply-To: <162582@nixpkgs.nixlore.dev>
References: <162582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162582#issuecomment-1057722934
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `cntr` test isn't a channel blocker?

Ah I guess not by the standard definition. It "blocks" the channel from advancing for 10 hours while we wait for it to time out, but it no, it's not a blocker blocker.
