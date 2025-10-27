From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: use makeOverridable for buildImage family of functions
Date: Mon, 27 Oct 2025 10:29:39 +0000
Message-ID: <208944.c3450568366@nixpkgs.nixlore.dev>
In-Reply-To: <208944@nixpkgs.nixlore.dev>
References: <208944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208944#issuecomment-3450568366
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,


Sorry to dig up old topics, but I came across something I can't fix and I'm looking for help.

Basically, I'm trying to find a way to override the `copyToRoot` attribute of `dockerTools.buildImage` with `overrideAttrs`.

Find the post with the details at https://discourse.nixos.org/t/override-image-tag-of-dockertools-buildimage-derivation/22102/3

If you have a clue on how to do that, feel free to reply here or in the forum, it might also help some other people.

Thanks in advance.

**edit 1**: ~~a solution has been found, feel free to comment to let me know if this is the right way to do that.~~
**edit 2**: I am still looking for a solution on this
