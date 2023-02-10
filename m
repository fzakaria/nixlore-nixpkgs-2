From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: silence stdout spam
Date: Fri, 10 Feb 2023 09:43:56 +0000
Message-ID: <215641.c1425525073@nixpkgs.nixlore.dev>
In-Reply-To: <215641@nixpkgs.nixlore.dev>
References: <215641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215641#issuecomment-1425525073
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, indeed. I like that PR's approach better since it only affects the `.desktop` file. That solves the main problem, because the desktop environment usually pipes stdout of programs into journald, while if you run slack from a terminal or by some other method, the stdout spam shouldn't necessarily go to journald so it's less of an issue.

Closing in favor of #213400.
