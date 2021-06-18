From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libvirtd: rename libvirtd group to libvirt
Date: Fri, 18 Jun 2021 20:56:49 +0000
Message-ID: <127364.c864269802@nixpkgs.nixlore.dev>
In-Reply-To: <127364@nixpkgs.nixlore.dev>
References: <127364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127364#issuecomment-864269802
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a WIP setup for the logging.
Now that I think about it I should move this `if trace else` stuff to a section that does or doesn't modify `users.users.x.extraGroups` to add `libvirt` as it can solve the automatic translation and I can improve the logging to show which user(s) have the deprecated groups
