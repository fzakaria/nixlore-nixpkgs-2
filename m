From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-05-29 -> 2021-06-03
Date: Fri, 04 Jun 2021 04:49:36 +0000
Message-ID: <125610.r675914427@nixpkgs.nixlore.dev>
In-Reply-To: <125610@nixpkgs.nixlore.dev>
References: <125610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125610#pullrequestreview-675914427
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux

```
[... /nixpkgs]$ ./result/bin/searchsploit Seo Panel 4.8.0

[...]
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                                                                                                                                                                                                                                                                                       |  Path
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Seo Panel 4.8.0 - 'category' Reflected XSS                                                                                                                                                                                                                                                                                                                                                           | php/webapps/49932.txt
SEO Panel 4.8.0 - 'order_col' Blind SQL Injection (1)                                                                                                                                                                                                                                                                                                                                                | php/webapps/49666.txt
SEO Panel 4.8.0 - 'order_col' Blind SQL Injection (2)                                                                                                                                                                                                                                                                                                                                                | php/webapps/49804.py
Seo Panel 4.8.0 - 'search_name' Reflected XSS                                                                                                                                                                                                                                                                                                                                                        | php/webapps/49931.txt
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Shellcodes: No Results

```

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
