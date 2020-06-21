From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/make-ext4-fs: increase fudge factor from 1.03 to 1.10
Date: Sun, 21 Jun 2020 18:03:36 +0000
Message-ID: <91214.c647161259@nixpkgs.nixlore.dev>
In-Reply-To: <91214@nixpkgs.nixlore.dev>
References: <91214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91214#issuecomment-647161259
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve noticed this too. The smaller the system is, the larger fudge factor you need.

I wish we could get rid of the fudge factor altogether. I think it might be better as a constant reserved space instead of a multiplier.

/cc @samueldr
