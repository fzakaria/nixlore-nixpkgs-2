From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starlette: 0.16.0 -> 0.17.1
Date: Tue, 30 Nov 2021 19:24:19 +0000
Message-ID: <146980.c982946511@nixpkgs.nixlore.dev>
In-Reply-To: <146980@nixpkgs.nixlore.dev>
References: <146980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146980#issuecomment-982946511
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried nixpkgs-review on this PR and it hung. However, the package builds for Python 3.9 and Python 3.8. It failed for Python 3.7 for what seems like an unrelated reason (it looks like flake8 doesn't build for 3.7).
