From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: precompile all trampolines
Date: Sun, 21 Feb 2021 00:20:13 +0000
Message-ID: <113592.c782770338@nixpkgs.nixlore.dev>
In-Reply-To: <113592@nixpkgs.nixlore.dev>
References: <113592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113592#issuecomment-782770338
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acowley I understand! Especially the user experience for reporting emacs bugs is a bit arcane. But the people there are very friendly and responsive :) I think people don't really care if you send a gigantic auto-generated email, but I remove the load-path shadows before submitting bugs unless I have a reason to suspect the shadowing could be relevant. In fact, if I am testing on the most recent commit and it reproduces with `emacs -Q`, I usually remove the whole auto-generated email.

Since compiler bugs are always scary and you did a great job of isolating the problem, I took the liberty of reporting it upstream myself (with attribution to you, but also emphasizing that it's my fault if the minimized testcase doesn't contain the bug): https://debbugs.gnu.org/cgi/bugreport.cgi?bug=46670
