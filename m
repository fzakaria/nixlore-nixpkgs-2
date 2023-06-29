From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbuffer: add gcc to LD_LIBRARY_PATH
Date: Thu, 29 Jun 2023 22:19:24 +0000
Message-ID: <213464.c1613873085@nixpkgs.nixlore.dev>
In-Reply-To: <213464@nixpkgs.nixlore.dev>
References: <213464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213464#issuecomment-1613873085
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think https://github.com/NixOS/nixpkgs/pull/238154 will fix this.  Let's not use `LD_LIBRARY_PATH` unless we get really really desperate.
