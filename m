From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchelfHook: improve arch/ABI compatibility, fix packages that use stdenvNoCC
Date: Sun, 19 Sep 2021 05:03:44 +0000
Message-ID: <137886.c922415970@nixpkgs.nixlore.dev>
In-Reply-To: <137886@nixpkgs.nixlore.dev>
References: <137886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137886#issuecomment-922415970
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries, it's a pretty common footgun. FYI you can rebase onto `git merge-base master staging` and force push before changing the base branch, to avoid the reviewer explosion.
