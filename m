From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.slimit: mark as disabled
Date: Sun, 09 May 2021 16:00:12 +0000
Message-ID: <122354.c835834098@nixpkgs.nixlore.dev>
In-Reply-To: <122354@nixpkgs.nixlore.dev>
References: <122354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122354#issuecomment-835834098
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd really prefer to remove wholly unmaintained & broken packages like this, but I guess that's trickier...

Seems like I actually added the package for django-pipeline's tests. Since the latter is marked as broken since October 2019, let's remove both of them.
