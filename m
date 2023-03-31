From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php80Extensions.blackfire: 1.86.4 -> 1.86.5
Date: Fri, 31 Mar 2023 10:21:44 +0000
Message-ID: <224033.r1366675389@nixpkgs.nixlore.dev>
In-Reply-To: <224033@nixpkgs.nixlore.dev>
References: <224033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224033#pullrequestreview-1366675389
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good

```
[nix-shell:~]$ php -dextension=/nix/store/sh7yw46i69ydx1iigy94673lqkdkdhn3-php-blackfire-1.86.5/lib/php/extensions/blackfire.so -v
PHP 8.2.4 (cli) (built: Mar 14 2023 16:11:05) (NTS)
Copyright (c) The PHP Group
Zend Engine v4.2.4, Copyright (c) Zend Technologies
    with Zend OPcache v8.2.4, Copyright (c), by Zend Technologies
    with blackfire v1.86.5~linux-x64-non_zts82, https://blackfire.io, by Blackfire
```

Reviewed-by: shyim <shyim@users.noreply.github.com>
