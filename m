From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2021-08-19 -> 2021-08-21
Date: Sat, 21 Aug 2021 07:40:17 +0000
Message-ID: <135035.r735476494@nixpkgs.nixlore.dev>
In-Reply-To: <135035@nixpkgs.nixlore.dev>
References: <135035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135035#pullrequestreview-735476494
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good to me
tested on x86_64-linux

```
[[...] nixpkgs]$ ./results/exploitdb/bin/searchsploit Laundry Booking Management System
[...]
------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
 Exploit Title                                                                                                                             |  Path
------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
Laundry Booking Management System 1.0 - 'Multiple' SQL Injection                                                                           | php/webapps/50219.txt
Laundry Booking Management System 1.0 - 'Multiple' Stored Cross-Site Scripting (XSS)                                                       | php/webapps/50220.txt
------------------------------------------------------------------------------------------------------------------------------------------- ---------------------------------
```

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
