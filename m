From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-05-26 -> 2021-05-29
Date: Mon, 31 May 2021 16:42:34 +0000
Message-ID: <125095.r672447568@nixpkgs.nixlore.dev>
In-Reply-To: <125095@nixpkgs.nixlore.dev>
References: <125095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125095#pullrequestreview-672447568
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux

```
[ [...] /nixpkgs]$ ./result/bin/searchsploit -e Selenium
[...]
------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
 Exploit Title                                                                                                                                              |  Path
------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
Selenium 3.141.59 - Remote Code Execution (Firefox/geckodriver)                                                                                             | linux/webapps/49915.rb
Selenium Web Server 1.0 - Cross-Site Scripting                                                                                                              | windows/remote/29045.txt
------------------------------------------------------------------------------------------------------------------------------------------------------------ ---------------------------------
Shellcodes: No Results
```

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
