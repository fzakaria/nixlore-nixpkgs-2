From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql-shell does not start and exits with SIGKILL
Date: Fri, 10 Feb 2023 09:43:49 +0000
Message-ID: <215652.c1425524949@nixpkgs.nixlore.dev>
In-Reply-To: <215652@nixpkgs.nixlore.dev>
References: <215652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215652#issuecomment-1425524949
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try starting mysqlsh in SQL mode (with `--sql`)? A wild guess, V8 is the cause of the problem.
