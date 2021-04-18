From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbsd.sys: fix build
Date: Sun, 18 Apr 2021 13:05:36 +0000
Message-ID: <119793.c821988812@nixpkgs.nixlore.dev>
In-Reply-To: <119793@nixpkgs.nixlore.dev>
References: <119793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119793#issuecomment-821988812
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Native compilation on x86_64-linux fails

I think that's fine.  This package should probably be NetBSD-only, but the meta.platforms line is commented out for some reason.  I'd like to leave it that way for now until I have a better handle on why that might have been.

Sound okay to you?
