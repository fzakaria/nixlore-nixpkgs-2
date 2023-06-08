From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: discard string context for X-Restart-Triggers
Date: Thu, 08 Jun 2023 03:21:12 +0000
Message-ID: <236367.c1581831504@nixpkgs.nixlore.dev>
In-Reply-To: <236367@nixpkgs.nixlore.dev>
References: <236367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236367#issuecomment-1581831504
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example ipv6-privacy-extensions.rules is used to build {98,99}-ipv6-privacy-extensions.rules

Ok, but why is the restart trigger `ipv6-privacy-extensions.rules` instead of `{98,99}-ipv6-privacy-extensions.rules`? If the thing being built is the thing that actually matters, then you *really* want that derivation to be the restart trigger, don't you?
