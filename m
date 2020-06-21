From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/make-ext4-fs: increase fudge factor from 1.03 to 1.10
Date: Sun, 21 Jun 2020 19:36:55 +0000
Message-ID: <91214.c647171908@nixpkgs.nixlore.dev>
In-Reply-To: <91214@nixpkgs.nixlore.dev>
References: <91214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91214#issuecomment-647171908
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably need a fixed offset, and a factor - but I assume it also depends on the type/amount of files you add. It's a bummer we can't just ask for the real size it needs to get some space.

I'm not really in favour of making the formula more complicated, by adding more empirically determined numbers, but I'm also not sure if there's any upper limits we're almost hitting, for which we need to be that conservative.
