From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Wed, 04 Oct 2023 17:26:16 +0000
Message-ID: <250792.c1747339690@nixpkgs.nixlore.dev>
In-Reply-To: <250792@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#issuecomment-1747339690
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you clarify what comments you refer to as nitpicking?

Since you make changes for two of my three new comments, it is likely that you think [the comment](https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1346159368) about `network.target` is nitpicking.  No, it is not.  I regard that as an error since `man systemd.special` says clearly that what you do is wrong.  It may works well but it is still wrong.

> it's unreasonably taking up hours

I do not understand what takes you hours to do since the changes you made according to reviews clearly does not need that much time.

I understand that nitpicking comments can be tiring.  So I seldom give them and when I do leave one, I say clearly that it is nitpicking.
