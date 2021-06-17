From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modemmanager: 1.14.2 -> 1.16.6
Date: Thu, 17 Jun 2021 16:45:23 +0000
Message-ID: <127235.c863397244@nixpkgs.nixlore.dev>
In-Reply-To: <127235@nixpkgs.nixlore.dev>
References: <127235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127235#issuecomment-863397244
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like modemmanager needs `libqmi` to get bumped to 1.28.6. Thankfully that's just an easy bump and `modemmanager` builds fine for me after that.

Also thanks for fixing that test, I uhhh quickly lost interest when I looked at doing it myself :sweat_smile: 

(minor nit, it's 1.14.12, not 1.14.2)
