From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tree-wide: convert rust with git deps to importCargoLock
Date: Thu, 28 Dec 2023 01:22:58 +0000
Message-ID: <221716.c1870733375@nixpkgs.nixlore.dev>
In-Reply-To: <221716@nixpkgs.nixlore.dev>
References: <221716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221716#issuecomment-1870733375
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @yu-re-ka apologies if this has been answered somewhere, but is there a reason for not using Cargo.lock from `${src}/Cargo.lock` ( where possible of course )

I think I've found answer, 
```
during evaluation because the option 'allow-import-from-derivation' is disabled
```
