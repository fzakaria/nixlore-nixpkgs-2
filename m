From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: Omit `--adapter` from invocations if `null` supplied
Date: Sun, 02 Jan 2022 16:45:57 +0000
Message-ID: <153147.c1003743621@nixpkgs.nixlore.dev>
In-Reply-To: <153147@nixpkgs.nixlore.dev>
References: <153147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153147#issuecomment-1003743621
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A warm welcome to the community!

It feels to me null would be more natural, however, I don't have strong feelings, curious what others think about it.

Regarding changing the default, I would probably do it in 2 steps, first merge this PR, then let different test the potentially breaking change (of changing the default).

There are more active people on caddy, I think this should get more attention once holidays are over.
