From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: remove unused dependencies
Date: Sun, 02 Aug 2020 02:00:32 +0000
Message-ID: <94108.c667612373@nixpkgs.nixlore.dev>
In-Reply-To: <94108@nixpkgs.nixlore.dev>
References: <94108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94108#issuecomment-667612373
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I looked into enabling the tests, but ran into various tooling related errors. I also tried `pythonImportsCheck`, but that claimed the module could not be found.

python by default will add the $PWD to `sys.path`, and can sometimes mess with imports because some compiled files won't be present.
