From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: Init module Waydroid
Date: Fri, 26 Nov 2021 03:57:13 +0000
Message-ID: <141076.c979679143@nixpkgs.nixlore.dev>
In-Reply-To: <141076@nixpkgs.nixlore.dev>
References: <141076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141076#issuecomment-979679143
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look at the logcat output: Apparently the android is stuck in a boot loop. And there are tons of error messages concerning none existing files or directories under `/data/user`. So my guess is this a permission/fs problem. That does not surprise me a lot, seeing that now the data in `/var/lib/waydroid` is partly owned by root and partly by my user. But this is all quite foreign to me, and I am not sure how to fix it.
