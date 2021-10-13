From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: fix systemd collector for node-exporter
Date: Wed, 13 Oct 2021 14:06:21 +0000
Message-ID: <141328.c942343161@nixpkgs.nixlore.dev>
In-Reply-To: <141328@nixpkgs.nixlore.dev>
References: <141328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141328#issuecomment-942343161
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to clutter this PR, but I just opened the very related

https://github.com/NixOS/nixpkgs/pull/141486

Which also fixes this issue by allowing `AF_UNIX` when needed and also fixing the `timex` collector, which is currently broken for similar reasons. I can remove my commit fixing the `systemd` collector if this one gets merged first.

Sorry, I should have checked the existing PRs first.
