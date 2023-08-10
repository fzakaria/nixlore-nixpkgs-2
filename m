From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: make rlwrap optional in wrapper
Date: Thu, 10 Aug 2023 09:30:38 +0000
Message-ID: <248207.c1672879785@nixpkgs.nixlore.dev>
In-Reply-To: <248207@nixpkgs.nixlore.dev>
References: <248207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248207#issuecomment-1672879785
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't mean as renaming the rlwrap binary when the option enabled, I mean add an additional renamed binary for the rlwarped one when the option enabled.
> 
> Without enabling option -> bin/bb(no rlwrap) With this option enabled -> bin/bb(no rlwrap), bin/bb-rlwrap (or whatever name it may be)

I understand this, but this is still surprising. I don't want to have 2 separate binaries depending on what I am doing, and I am using `alias bb=rlwrap bb` for a few years already before this wrapper and never had issues in my use cases.
