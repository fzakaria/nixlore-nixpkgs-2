From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wxPython: fix build on darwin
Date: Sun, 11 Oct 2020 06:41:41 +0000
Message-ID: <99586.c706658633@nixpkgs.nixlore.dev>
In-Reply-To: <99586@nixpkgs.nixlore.dev>
References: <99586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99586#issuecomment-706658633
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed frameworks are just libraries with some extra stuff. Framework flags are also setup automatically, but that is most likely skipped because it's they are native inputs here.
