From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/apache-httpd: remove extra line in phpIni
Date: Sat, 19 Jun 2021 03:10:20 +0000
Message-ID: <127065.c864346964@nixpkgs.nixlore.dev>
In-Reply-To: <127065@nixpkgs.nixlore.dev>
References: <127065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127065#issuecomment-864346964
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've had pretty awesome `php` packages for a while now, and @jtojnar maintains old `php` versions which are awesome too... should we just remove `phpOptions` options and promote a single way to modify `php.ini` through `php.buildEnv`? I don't know... 🤷‍♂️
