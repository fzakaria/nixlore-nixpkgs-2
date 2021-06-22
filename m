From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: remove unused dependencies
Date: Tue, 22 Jun 2021 00:28:54 +0000
Message-ID: <94108.c865434055@nixpkgs.nixlore.dev>
In-Reply-To: <94108@nixpkgs.nixlore.dev>
References: <94108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94108#issuecomment-865434055
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused, was this supposed to add `pillow` and `numpy` or not?
AFAICT It added them to the argument set in, but forgot to add them to the `propagatedBuildInputs`, and then they later got removed from the argument set because they were unused.

I'm building an application where in one of the phases `pip` tries and fails to find `numpy` and `pillow`.
