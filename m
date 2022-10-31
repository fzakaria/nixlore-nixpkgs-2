From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: include upstream udev rules
Date: Mon, 31 Oct 2022 19:20:33 +0000
Message-ID: <198823.c1297558728@nixpkgs.nixlore.dev>
In-Reply-To: <198823@nixpkgs.nixlore.dev>
References: <198823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198823#issuecomment-1297558728
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The seat rules (71, 73) are definitely already getting loaded by something without this PR.
> 
> Does udev search its own rules by default without needing them in udevPackages?

Is there a difference between explicit and implicit including those rules? Otherwise, this PR would not fix the vconsole-setup triggering issue for me. But it does.
