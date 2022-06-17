From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: ShellCheck trivial builder output
Date: Fri, 17 Jun 2022 20:07:42 +0000
Message-ID: <149934.c1159194875@nixpkgs.nixlore.dev>
In-Reply-To: <149934@nixpkgs.nixlore.dev>
References: <149934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149934#issuecomment-1159194875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @KAction There's been a lot of discussion about variable quoting online, especially on Stack Overflow and the sister sites. Based on that it seems pretty clear that the expert consensus is that it's better to just always quote variables.

For general scripts that is also right and correct but in nix we control the contents of certain variables like ``$out`` and it is ensured that they never contain spaces.
