From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add option neededForBoot
Date: Fri, 14 Jan 2022 18:45:43 +0000
Message-ID: <155017.c1013369861@nixpkgs.nixlore.dev>
In-Reply-To: <155017@nixpkgs.nixlore.dev>
References: <155017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155017#issuecomment-1013369861
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

having the unit fail is probably not a good idea. have you tried removing the `before` as well? would be nice to *start* those units at boot regardless of whether the device is attached, but only have them complete when the device appears. not sequencing them *before* subsequent services and targets might allow that.
