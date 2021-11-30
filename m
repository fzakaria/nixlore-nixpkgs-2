From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: User management: passwordFile does not work as advertised on current stable NixOS
Date: Tue, 30 Nov 2021 19:32:34 +0000
Message-ID: <148044.c982952686@nixpkgs.nixlore.dev>
In-Reply-To: <148044@nixpkgs.nixlore.dev>
References: <148044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148044#issuecomment-982952686
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried without `| tr -d '\n'`? That shouldn't be needed.

Can you compare the contents of `/etc/passwd` and `/etc/shadow` in both cases?
