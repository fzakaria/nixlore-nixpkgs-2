From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] git-sync: Wrap both binaries
Date: Thu, 12 Aug 2021 19:00:09 +0000
Message-ID: <131212.c897891408@nixpkgs.nixlore.dev>
In-Reply-To: <131212@nixpkgs.nixlore.dev>
References: <131212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131212#issuecomment-897891408
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build fails with `Builder called die: Cannot wrap '/nix/store/2jkfs5jgxk30aaldjsbjb0nk5bjfk6a9-git-sync-20151024/bin/git-sync-on-inotify' because it is not an executable file`

needs 0c98c6bbc43daa8af7554a3efe1983c0c096d979 backported too
