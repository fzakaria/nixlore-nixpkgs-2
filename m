From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonRelaxDepsHook: fix usage in packages with `-` in pname
Date: Fri, 10 Jun 2022 07:59:57 +0000
Message-ID: <176721.c1152084979@nixpkgs.nixlore.dev>
In-Reply-To: <176721@nixpkgs.nixlore.dev>
References: <176721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176721#issuecomment-1152084979
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > When pname includes - or some other non alpha-numeric characters...
> 
> The guidelines says that `pname` should be normalized according to PEP 0503. Thus only `-` should be part of a package's `pname` (at least new packages).  

Huh... Ok. Are you saying that we should only convert `-` to `_` them? I can also do this instead, it is just that the current regex should be more complete according to the PEP 0491 guidelines.
