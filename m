From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] smokeping service improvements
Date: Mon, 01 Nov 2021 21:47:46 +0000
Message-ID: <144127.c956675570@nixpkgs.nixlore.dev>
In-Reply-To: <144127@nixpkgs.nixlore.dev>
References: <144127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144127#issuecomment-956675570
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you squash the commits a bit?

Ah, I left an unintentional `fixup!` commit in, that's fixed now.

Beyond that, the commits are already self-contained, that is, they work independently of each other, so that if one makes a problem in the future, it can be easily reverted.
