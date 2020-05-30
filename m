From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Sat, 30 May 2020 11:11:54 +0000
Message-ID: <89178.r421397738@nixpkgs.nixlore.dev>
In-Reply-To: <89178@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#pullrequestreview-421397738
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am confused by this PR. Is my understanding correct that you change the default configuration such that in situation where Postfix *could* authenticate itself with a proper TLS certificate it *won't*? How is that beneficial for anyone?
