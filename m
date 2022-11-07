From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php-parallel-lint: fix build
Date: Mon, 07 Nov 2022 18:49:16 +0000
Message-ID: <200049.c1306040788@nixpkgs.nixlore.dev>
In-Reply-To: <200049@nixpkgs.nixlore.dev>
References: <200049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200049#issuecomment-1306040788
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably should not have tools that do not behave differently in different PHP versions in `php.packages` but have a single version in top-level. Then we would have a single `box` attribute built against PHP 8.1 used for building all versions of `php-parallel-lint`.
