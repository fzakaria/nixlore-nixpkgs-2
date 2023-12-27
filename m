From: "jzbor" <jzbor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: Argument #2 ($key) cannot be empty in file...
Date: Wed, 27 Dec 2023 21:57:50 +0000
Message-ID: <253536.c1870652161@nixpkgs.nixlore.dev>
In-Reply-To: <253536@nixpkgs.nixlore.dev>
References: <253536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253536#issuecomment-1870652161
X-GitHub-Login: jzbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And you're nto affected by the following case? [nextcloud/server#34012 (comment)](https://github.com/nextcloud/server/issues/34012#issuecomment-1807093454)

I though I was, but changing it didn't fix the issue. I would be fine with replacing it, discarding the old secret store altogether, but I can't figure out how to do this.

> You however can like this:

Thanks! I'll try it and report back...
