From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libvirtd: rename libvirtd group to libvirt
Date: Fri, 18 Jun 2021 20:08:46 +0000
Message-ID: <127364.c864250526@nixpkgs.nixlore.dev>
In-Reply-To: <127364@nixpkgs.nixlore.dev>
References: <127364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127364#issuecomment-864250526
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look for examples of group renames to see if this kind of smooth migration had been done before but I couldn't find anything other than this: https://github.com/NixOS/nixpkgs/commit/e33cccd68677e410c1387b4c7828070abe654913


Do you have an example of any kind of runtime level warning?


I should be able to add some nix that checks for `libvirtd` and adds the user to `libvirt` too

I'll swap back to master closer to when the PR is almost ready :+1:

---
edit: ahh `builtins.trace "blah"` looks like the ticket
