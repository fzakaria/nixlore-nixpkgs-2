From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonRelaxDepsHook: fix usage in packages with `-` in pname
Date: Thu, 09 Jun 2022 22:05:21 +0000
Message-ID: <176721.c1151667632@nixpkgs.nixlore.dev>
In-Reply-To: <176721@nixpkgs.nixlore.dev>
References: <176721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176721#issuecomment-1151667632
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When pname includes - or some other non alpha-numeric characters...

The guidelines says that `pname` should be normalized according to PEP 0503. Thus only `-` should be part of a package's `pname` (at least new packages).
