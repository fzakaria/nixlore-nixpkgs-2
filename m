From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py3c: fix build on darwin
Date: Sat, 01 May 2021 23:37:01 +0000
Message-ID: <121447.c830709528@nixpkgs.nixlore.dev>
In-Reply-To: <121447@nixpkgs.nixlore.dev>
References: <121447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121447#issuecomment-830709528
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option would be removing `-Werror` from `test/setup.py`. Although your approach is probably cleaner. I've also run into the same issue as you on Linux, though.
