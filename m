From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 19.03.4 -> 20.10.2
Date: Fri, 15 Jan 2021 00:22:25 +0000
Message-ID: <108960.c760561299@nixpkgs.nixlore.dev>
In-Reply-To: <108960@nixpkgs.nixlore.dev>
References: <108960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108960#issuecomment-760561299
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))

Shouldn’t somebody have checked this before merge? This commit broke the channel-blocking `nixos.tests.docker` test: #109416.
