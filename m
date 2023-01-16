From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: GameConqueror
Date: Mon, 16 Jan 2023 18:20:20 +0000
Message-ID: <107650.c1384417146@nixpkgs.nixlore.dev>
In-Reply-To: <107650@nixpkgs.nixlore.dev>
References: <107650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107650#issuecomment-1384417146
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgonyea the error means a dependency is missing.

When searching the error message in nixpkgs, i found this commit: https://github.com/NixOS/nixpkgs/commit/88f749545c8a3299bdf6f856285c32058063f6cf

Maybe you should also use `buildPythonApplication`.

The use of `python3` and `python310Packages` might lead to mixing different python versions and cause issue.
