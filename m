From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: Replace MRAN with Posit
Date: Mon, 06 Mar 2023 10:36:33 +0000
Message-ID: <219275.c1455884472@nixpkgs.nixlore.dev>
In-Reply-To: <219275@nixpkgs.nixlore.dev>
References: <219275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219275#issuecomment-1455884472
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible to retrieve the JSON list of available dates via: https://packagemanager.rstudio.com/__api__/repos/2/transaction-dates
Take the last one of the list, and you're at the latest version.

You may also want to consider this:

> For projects that require strict reproducibility, selecting the Lock Package Data
check box will guarantee you always receive same packages.

https://packagemanager.rstudio.com/__docs__/admin/getting-started/user-guide/#ui-frozen-urls
