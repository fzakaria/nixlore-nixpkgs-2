From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] sentry-cli: 1.74.3 -> 2.5.0
Date: Wed, 27 Jul 2022 05:33:43 +0000
Message-ID: <183059.c1196283890@nixpkgs.nixlore.dev>
In-Reply-To: <183059@nixpkgs.nixlore.dev>
References: <183059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183059#issuecomment-1196283890
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per 2.0.0's [changelog](https://github.com/getsentry/sentry-cli/releases/tag/2.0.0):
> Most of introduced API changes are backward compatible through hidden aliases, so there is no immediate need for users developing 3rd party tools to make all the changes immediatelly.

Due to this, I'm inclined to agree with you. cc @SuperSandro2000 for a second opinion ~~(so I don't get yelled at)~~.
