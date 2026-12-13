From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sun, 13 Dec 2026 18:17:50 +0000
Message-ID: <552103.c7677653426@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7677653426
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, thanks for the work on this!
> 
> How would one configure multiple provisioning operations for the same object type with different reconciliation policies?
> 
> I have a use case that's not really supported in the current shape. I'd like to manage both "human" and "machine" Accounts in stalwart. The machine accounts should be reconciled and the human accounts upserted.
> 
> Both would be account objects potentially even in the same domain.
> 
> The previously removed `extraPlans` would've solved this problem for me.

i realized this issue with `scope` too! the next push in a few days (been dealing with finals, sorry!) will have an `extra` option that lets you define more operations for the same object type
