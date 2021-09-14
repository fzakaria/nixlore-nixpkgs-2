From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop crashes on startup
Date: Tue, 14 Sep 2021 10:51:12 +0000
Message-ID: <137659.c919037941@nixpkgs.nixlore.dev>
In-Reply-To: <137659@nixpkgs.nixlore.dev>
References: <137659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137659#issuecomment-919037941
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using telegram-desktop from unstable seems to solve the issue for me, backporting #132860 should do the trick.
