From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] task-spooler: init at 1.0.1
Date: Tue, 22 Dec 2020 10:30:40 +0000
Message-ID: <107381.c749471093@nixpkgs.nixlore.dev>
In-Reply-To: <107381@nixpkgs.nixlore.dev>
References: <107381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107381#issuecomment-749471093
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's ts in nixpkgs. Not 1.0.1 though.

Aha! I searched for "task-spooler", which is the debian package name (and the name used on the internet, how I came across the tool in the first place).

> (I wrote ts, so thank you :)

:-)

I'll update the PR later, to merge with the existing expression.

How do you feel about the debian patches (renaming 'ts' to 'tsp')? I frequently use 'ts' from moreutils, so I enabled them by default in this expression, but applying the patches now would be a breaking change...
