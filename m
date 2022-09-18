From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 5.4.0 -> 5.5.0
Date: Sun, 18 Sep 2022 16:43:04 +0000
Message-ID: <191628.c1250345174@nixpkgs.nixlore.dev>
In-Reply-To: <191628@nixpkgs.nixlore.dev>
References: <191628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191628#issuecomment-1250345174
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:confused: would have thought that would also catch the `pkgsStatic` case but it doesn't appear to

Perhaps we should just unconditionally change it to `"linux-"', which seems to catch all cases because the code in context uses a wildcard after that.
