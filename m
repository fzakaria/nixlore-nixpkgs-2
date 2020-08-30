From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd fails to build since systemd 246 upgrade
Date: Sun, 30 Aug 2020 16:09:36 +0000
Message-ID: <96663.c683438899@nixpkgs.nixlore.dev>
In-Reply-To: <96663@nixpkgs.nixlore.dev>
References: <96663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96663#issuecomment-683438899
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sigh. I wish our CI would complain loudly if we break things that depend on other thing inside PRs...

I think i ran `nixpkgs-review` off the PR, and it's around 17k rebuilds. 

The other issue is that there's 1000's of already failing packages, it's very difficult to know what failed as a result of your change.
