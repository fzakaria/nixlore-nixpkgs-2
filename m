From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.03] Firefox 79
Date: Wed, 05 Aug 2020 23:02:39 +0000
Message-ID: <94746.c669588438@nixpkgs.nixlore.dev>
In-Reply-To: <94746@nixpkgs.nixlore.dev>
References: <94746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94746#issuecomment-669588438
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting a segfault when trying to execute this on nixos-unstable. Just before the crash it spits out an error about fontconfig. I guess that might be a fontconfig and/or glibc upgrade that broke compat with the running system?

That being said test are running just fine.
