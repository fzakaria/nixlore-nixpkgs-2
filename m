From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep: init at 0.73.0
Date: Sun, 21 Nov 2021 17:06:26 +0000
Message-ID: <141763.c974856018@nixpkgs.nixlore.dev>
In-Reply-To: <141763@nixpkgs.nixlore.dev>
References: <141763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141763#issuecomment-974856018
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work for me, I just tried this:

`semgrep-core -dump_ast <path/to/some/c/file> -lang c`

I also tried `spacegrep --help`, which did give some weird output when pressing q to close less.

Note: 0.74.0 is out now too (no need to update right now, but I just saw it)
