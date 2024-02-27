From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Tue, 27 Feb 2024 23:53:58 +0000
Message-ID: <245155.c1967929936@nixpkgs.nixlore.dev>
In-Reply-To: <245155@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#issuecomment-1967929936
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> if it's not possible to use it on a remote machine (at least that's my assumption based on what I've written above).

Looking at the [notify_push README](https://github.com/nextcloud/notify_push), I would assume that it's not needed to pass the `config.php`. And I can't find anything indicating, that `notify_push` should indeed run on the same machine.

I mean it probably makes sense to have it on the same machine, but I don't think we should enforce that here (but instead remove the dependency on the nextclouds `config.php`).
