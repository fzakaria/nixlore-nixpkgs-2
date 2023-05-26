From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs refactor
Date: Fri, 26 May 2023 13:56:51 +0000
Message-ID: <233301.c1564434350@nixpkgs.nixlore.dev>
In-Reply-To: <233301@nixpkgs.nixlore.dev>
References: <233301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233301#issuecomment-1564434350
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'd be enough to just remove the null defaults. It's a deprecated pattern and we should first have to evaluate whether we even need the ability to disable those things. Big feature toggles like nativeComp or UI toolkit make sense but I don't think we need the ability to turn of every little library.
