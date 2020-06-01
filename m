From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nslcd: pull in network-online.target
Date: Mon, 01 Jun 2020 21:34:11 +0000
Message-ID: <89323.c637120568@nixpkgs.nixlore.dev>
In-Reply-To: <89323@nixpkgs.nixlore.dev>
References: <89323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89323#issuecomment-637120568
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In manual cases (like user logins) there isn't a problem: a query fails and then tries again. I ran into issues when having services (managed by `systemd`) depend on `ldap` users, though.
