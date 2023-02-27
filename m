From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python-updates - major updates - 2023-02-27
Date: Mon, 27 Feb 2023 16:16:47 +0000
Message-ID: <218614.c1446623825@nixpkgs.nixlore.dev>
In-Reply-To: <218614@nixpkgs.nixlore.dev>
References: <218614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218614#issuecomment-1446623825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sphinx fails to import certain extension on their latest version @SuperSandro2000
> * sphinx-applehelp 1.0.4 (reverted)
> * sphinx-htmlhelp 2.0.1 (reverted)

That is already the case for certain other extensions. I don't know how to properly fix it but adding them to the sphinx build itself somehow made it work. Probably sphinx does not handle well our usecase.
