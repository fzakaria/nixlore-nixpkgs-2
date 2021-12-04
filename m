From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.11] linux: CONFIG_ASHMEM=y, CONFIG_ANDROID=y
Date: Sat, 04 Dec 2021 14:35:03 +0000
Message-ID: <148442.c986037646@nixpkgs.nixlore.dev>
In-Reply-To: <148442@nixpkgs.nixlore.dev>
References: <148442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148442#issuecomment-986037646
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > seems quite risk.
> 
> Why?

Adding a whole bunch of code that only serves a very specific purpose. But again, maybe we already have a bunch amount of modules on kernel that only servers specific purposes.

Anyway, I am not sure about backporting this until this stabilizes a little on unstable, but other people may have different opinions.
