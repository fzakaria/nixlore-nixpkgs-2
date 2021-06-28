From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_13: init at 5.13
Date: Mon, 28 Jun 2021 18:48:19 +0000
Message-ID: <128502.c869932036@nixpkgs.nixlore.dev>
In-Reply-To: <128502@nixpkgs.nixlore.dev>
References: <128502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128502#issuecomment-869932036
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer if the PR which introduces a new kernel marked the modules as broken too. Else I fear that we might end up having tons of unmarked broken modules again.

It's much easier to do it when the kernel has just been introduced using nixpkgs-review etc. than doing it after the fact.
