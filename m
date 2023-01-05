From: "j0lol" <j0lol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesnook: init at 2.5.7
Date: Thu, 05 Jan 2023 19:53:01 +0000
Message-ID: <209203.c1372663740@nixpkgs.nixlore.dev>
In-Reply-To: <209203@nixpkgs.nixlore.dev>
References: <209203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209203#issuecomment-1372663740
X-GitHub-Login: j0lol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build by source, but there is a git dep without a lockfile, which is unsupported by buildNpmPackage. darwin is also untested.
