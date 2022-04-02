From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: enable tests
Date: Sat, 02 Apr 2022 13:13:57 +0000
Message-ID: <151035.c1086638712@nixpkgs.nixlore.dev>
In-Reply-To: <151035@nixpkgs.nixlore.dev>
References: <151035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151035#issuecomment-1086638712
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to leave the `md5sum` and `sha*sum` tests disabled for now as the `SIGPIPE` issue is quite difficult to fathom and it's better having coverage from _most_ tests than none at all.
