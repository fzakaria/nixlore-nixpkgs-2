From: "cwyc" <cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luks: automatic tpm unlocking
Date: Mon, 06 Nov 2023 23:15:34 +0000
Message-ID: <134577.c1797013481@nixpkgs.nixlore.dev>
In-Reply-To: <134577@nixpkgs.nixlore.dev>
References: <134577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134577#issuecomment-1797013481
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure my code can be merged. It's sort of hacky, and systemd already has a pretty good implementation of this feature. Too bad we can't use it until the OS transitions to a systemd-managed boot environment

A while ago I tried running the systemd-cryptenroll tools in initrd independently of systemd, but I was stuck on some linker issue.

Maybe this could be refactored into a standalone module, that can be easily dropped into a configuration.
