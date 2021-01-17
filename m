From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graph-cli: init at 0.1.7
Date: Sun, 17 Jan 2021 18:09:48 +0000
Message-ID: <109562.c761854621@nixpkgs.nixlore.dev>
In-Reply-To: <109562@nixpkgs.nixlore.dev>
References: <109562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109562#issuecomment-761854621
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There don't appear to be any tests; the Makefile in the GitHub repo references a nonexistent `tests` directory. For this reason, I've disabled `doCheck` and run `pythonImportsCheck` instead.
