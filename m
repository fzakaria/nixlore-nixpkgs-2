From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimp: fix build on aarch64-darwin
Date: Sat, 01 Oct 2022 00:49:10 +0000
Message-ID: <193680.c1264175214@nixpkgs.nixlore.dev>
In-Reply-To: <193680@nixpkgs.nixlore.dev>
References: <193680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193680#issuecomment-1264175214
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing from your force-push that we saw the same failure on x86_64 (the same basic test failures from the issue). I came here to link a commit updating the patch, but I think I like selectively applying it as in your most-recent push. :)

Edit: hah. Recent push is roughly what I had, though I used `os.uname()` :)
