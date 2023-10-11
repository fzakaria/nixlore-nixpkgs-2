From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] projecteur: patch udev rule
Date: Wed, 11 Oct 2023 20:02:03 +0000
Message-ID: <260492.c1758448218@nixpkgs.nixlore.dev>
In-Reply-To: <260492@nixpkgs.nixlore.dev>
References: <260492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260492#issuecomment-1758448218
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From the linked issue it is not clear to me why this change is necessary, could you elaborate on this?

Without this patch, the user doesn't have access to `/dev/uinput` and therefore, cannot have access to custom device mappings.

That udev rule can also be found in many places in nixpkgs... example for [evdevremapkeys](https://search.nixos.org/packages?channel=23.05&show=evdevremapkeys&from=0&size=50&sort=relevance&type=packages&query=evdevremapkeys).
