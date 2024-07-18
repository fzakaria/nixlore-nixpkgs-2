From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: data corruption on ordinary system shutdown
Date: Thu, 18 Jul 2024 18:28:00 +0000
Message-ID: <255783.c2237235341@nixpkgs.nixlore.dev>
In-Reply-To: <255783@nixpkgs.nixlore.dev>
References: <255783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255783#issuecomment-2237235341
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For which purpose?
> For working around the data corruption issue, the current proposed solution is to use `graceful node shutdown`.

I thought that this comment https://github.com/NixOS/nixpkgs/issues/255783#issuecomment-2114508450 suggested the kill-all script instead of the graceful shutdown.
