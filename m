From: "MasseR" <MasseR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix the syntax error on tt-rss config file
Date: Wed, 08 Dec 2021 07:02:50 +0000
Message-ID: <148696.c988552156@nixpkgs.nixlore.dev>
In-Reply-To: <148696@nixpkgs.nixlore.dev>
References: <148696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148696#issuecomment-988552156
X-GitHub-Login: MasseR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should the config.php omit the entire password setting or should it be set empty?

In effect, would this do the trick?

``` php
putenv('TTRSS_DB_PASS=' . ''); 
```
