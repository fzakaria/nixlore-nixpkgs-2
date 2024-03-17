From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sun, 17 Mar 2024 18:27:20 +0000
Message-ID: <216245.c2002566353@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-2002566353
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤔 Hey @fufexan I did just notice [this on the Howdy wiki page](https://github.com/boltgolt/howdy/wiki/Common-issues#not-working-after-suspendinghibernating-with-lid-closed). I wonder if this could possibly fix it?

I can't try it out atm since the PR's pam module isn't updated to the latest version. Since we did find that it breaks almost immediately after suspending and waking up the computer; could try changing that setting the troubleshooting guide says and see if that fixes it. If it doesn't, then I could go and make an issue about it on the Howdy git repo and hopefully find what could be possibly the issue.
