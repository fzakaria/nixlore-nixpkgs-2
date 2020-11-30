From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: use gold linker to speedup build
Date: Mon, 30 Nov 2020 08:28:16 +0000
Message-ID: <98331.c735635767@nixpkgs.nixlore.dev>
In-Reply-To: <98331@nixpkgs.nixlore.dev>
References: <98331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98331#issuecomment-735635767
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather go to the full LLVM road after I've spent a sunday debugging aarch64 builds. Mozilla doesn't test builds with GCC anymore so it will always be a battle to support GCC. There are a enough distributions that will still use GCC so there will be support (and patches) for that but I am not convinced we want to fight that battle for a marginal benefit.
