From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: update patches
Date: Fri, 19 Nov 2021 17:04:46 +0000
Message-ID: <146463.c974247695@nixpkgs.nixlore.dev>
In-Reply-To: <146463@nixpkgs.nixlore.dev>
References: <146463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146463#issuecomment-974247695
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tests seem to have failed on a subtest of git 2.34 `t2200-add-update.sh ................................ Dubious, test returned 1 (wstat 256, 0x100)` https://github.com/git/git/blob/master/t/t2200-add-update.sh I can't really see anything in that test that seems bash specific. I'm going to try to do the eval again just to see if it is a flaky test.

I was able to get it passing locally with `--cores 1`
