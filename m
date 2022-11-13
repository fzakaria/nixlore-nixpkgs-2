From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php80.packages.php-parallel-lint: Fix build
Date: Sun, 13 Nov 2022 20:57:54 +0000
Message-ID: <201072.c1312819983@nixpkgs.nixlore.dev>
In-Reply-To: <201072@nixpkgs.nixlore.dev>
References: <201072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201072#issuecomment-1312819983
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, does not seem to work. Box includes some of its own code into the PHAR so the program fails:

```
Parse error: syntax error, unexpected ':', expecting ';' or '{' in phar:///nix/store/fxb6fz9hcs6d28kjry075qsary3n4mj2-php-php-parallel-lint-1.3.2/libexec/php-parallel-lint/php-parallel-lint.phar/.box/src/Checker.php on line 8
```
