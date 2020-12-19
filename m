From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: fix missing icon issue
Date: Sat, 19 Dec 2020 05:54:23 +0000
Message-ID: <107016.c748424673@nixpkgs.nixlore.dev>
In-Reply-To: <107016@nixpkgs.nixlore.dev>
References: <107016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107016#issuecomment-748424673
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems reasonable to me.  The `firefox` package already uses an abstract icon name.

Should we copy all icons in `chrome/icons/default/`?  The `firefox` package copies `default16.png`, ..., and `default128.png`.
We should also fix `thunderbird-bin`.
