From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nitter: update module options
Date: Sun, 14 May 2023 11:51:22 +0000
Message-ID: <226116.c1546881586@nixpkgs.nixlore.dev>
In-Reply-To: <226116@nixpkgs.nixlore.dev>
References: <226116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226116#issuecomment-1546881586
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't this simply use `freeformType` instead of mirroring upstream's list of options?

Because just looking at this MR, it doesn't look like the module system actually needs to know about any of the options that were added.
