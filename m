From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Wed, 07 Sep 2022 09:05:16 +0000
Message-ID: <184511.c1239115831@nixpkgs.nixlore.dev>
In-Reply-To: <184511@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#issuecomment-1239115831
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but would it not make sense to split this into two files?

Fair point actually. Is the Node version of Playwright something else that the driver bundle we need? If so, it might be worth it to make three packages: `pythonPackages.playwright`, `nodePackages.playwright` and `playwright-common`.

Nevertheless, you can use `pythonPackages.playwright.browsers` when using the Node version as well.
