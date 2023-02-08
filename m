From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: unlink withNuma from withEmbedded
Date: Wed, 08 Feb 2023 16:38:45 +0000
Message-ID: <215334.c1422913952@nixpkgs.nixlore.dev>
In-Reply-To: <215334@nixpkgs.nixlore.dev>
References: <215334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215334#issuecomment-1422913952
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is used in nixpkgs by `amarok` since #195644, so we can't easily get rid of this

Thanks. Won't change.

As NUMA is unrelated to embedded. I'm repurposing PR to reflect it.
https://dev.mysql.com/doc/refman/8.0/en/source-configuration-options.html#option_cmake_with_numa
