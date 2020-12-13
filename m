From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-upstream: init at 0.1.5
Date: Sun, 13 Dec 2020 16:24:21 +0000
Message-ID: <105674.c744031974@nixpkgs.nixlore.dev>
In-Reply-To: <105674@nixpkgs.nixlore.dev>
References: <105674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105674#issuecomment-744031974
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too think that we should keep it as is. Binary patching should be avoided as much as possible because it would require quite a lot more work to upgrade packages on a regular basis.

This could solved more cleanly by submitting a PR upstream to suppress the message if `git-remote-rad` is found in `PATH`.
