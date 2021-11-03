From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add {pre,post}StartElevated
Date: Wed, 03 Nov 2021 13:29:56 +0000
Message-ID: <144444.c959080197@nixpkgs.nixlore.dev>
In-Reply-To: <144444@nixpkgs.nixlore.dev>
References: <144444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144444#issuecomment-959080197
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For convenience I'll copy/paste what I said in the linked discussion, on why I **don't** think these options are a good idea:

> Just an opinion but… I think we should continue to not offer a convenient way to run commands as root for systemd services which don’t run as root. I don’t like the idea of promoting running preStart scripts as root when there are better ways to achieve the same results. In the few cases where there are no better alternatives having to use a special prefix seems like an acceptable cost.
