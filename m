From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: Give it a `pname`
Date: Fri, 21 Aug 2020 17:23:24 +0000
Message-ID: <95875.c678401664@nixpkgs.nixlore.dev>
In-Reply-To: <95875@nixpkgs.nixlore.dev>
References: <95875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95875#issuecomment-678401664
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say 2.

Or remove name, and set pname = targetPrefix + basename.

It's only relevant when debugging cross platform, but I'm sure for some it's appreciated
