From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.debugpy fails to build with Python 3
Date: Fri, 20 Nov 2020 16:47:42 +0000
Message-ID: <104125.c731279493@nixpkgs.nixlore.dev>
In-Reply-To: <104125@nixpkgs.nixlore.dev>
References: <104125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104125#issuecomment-731279493
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by reverting greenlet back to 0.4.16: https://github.com/NixOS/nixpkgs/pull/104327
