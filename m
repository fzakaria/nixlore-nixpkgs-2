From: "nullishamy" <nullishamy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grapejuice can be broken by new wine versions
Date: Fri, 10 Mar 2023 19:45:39 +0000
Message-ID: <220062.c1464327954@nixpkgs.nixlore.dev>
In-Reply-To: <220062@nixpkgs.nixlore.dev>
References: <220062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220062#issuecomment-1464327954
X-GitHub-Login: nullishamy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. I think the issue mainly lies with the fact Nix does not edit the resulting config file, but the source itself. Unless Nix prods into XDG config home, there's not much we can do about it.
