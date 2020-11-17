From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: 82.0.3 -> 83.0
Date: Tue, 17 Nov 2020 18:57:48 +0000
Message-ID: <104051.c729133633@nixpkgs.nixlore.dev>
In-Reply-To: <104051@nixpkgs.nixlore.dev>
References: <104051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104051#issuecomment-729133633
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh and here it begins the Pipewire patch madness that I did fear :/

I am not really in favor of continuing it like this.. We are dependent on the fedora patches and none of us is watching what fedora is doing (to other packages at the same time) nor do we have an automated test to verify it actually works.

I'd be in favor of just disabling pipewire for now and wait until it finally is *stable* in Firefox upstream.
