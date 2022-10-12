From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Wed, 12 Oct 2022 07:29:29 +0000
Message-ID: <184511.c1275714151@nixpkgs.nixlore.dev>
In-Reply-To: <184511@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#issuecomment-1275714151
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> basically the same

then it would make sense to factor-out playwright into a global package
as input for the language-specific playwright packages (python, node, ...)

challenge: revision numbers
ideally set an env to override `browsers.json` 

> assuming `.` is this PR

no, this is part of a vscode build, where playwright is needed for testing.
without this, playwright would download binaries to `~/.cache/ms-playwright`
