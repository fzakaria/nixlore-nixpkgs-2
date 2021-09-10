From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rabbitmq: add manager plugin option
Date: Fri, 10 Sep 2021 12:31:17 +0000
Message-ID: <136143.c916869163@nixpkgs.nixlore.dev>
In-Reply-To: <136143@nixpkgs.nixlore.dev>
References: <136143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136143#issuecomment-916869163
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I see the problem, this doesn't define a default.
I've tested with the option enabled, but it seems that if it's not enabled it creates some problems.

the reason behind not using mkEnableOption is that I haven't seen it much used.
