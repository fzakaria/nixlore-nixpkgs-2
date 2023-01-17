From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 13.2 fails to start
Date: Tue, 17 Jan 2023 09:01:02 +0000
Message-ID: <211117.c1385051606@nixpkgs.nixlore.dev>
In-Reply-To: <211117@nixpkgs.nixlore.dev>
References: <211117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211117#issuecomment-1385051606
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, I cannot reproduce this error here. Secondly, the missing of `/bin/uname` should not be the cause of the problem as it has existed for a very long time and doesn't prevent Mathematica from starting. So according to your clues, it appears that `init_13.2.0.0.m` has something to do with the crash. Instead of deleting the whole file, what will happen if you put an empty file under the same name?
