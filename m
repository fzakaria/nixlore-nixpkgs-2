From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chipsec: 1.5.1 -> 1.6.1
Date: Mon, 29 Mar 2021 00:01:05 +0000
Message-ID: <117624.r622798835@nixpkgs.nixlore.dev>
In-Reply-To: <117624@nixpkgs.nixlore.dev>
References: <117624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117624#pullrequestreview-622798835
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, doesn't work for me :/

```
> sudo ./result/bin/chipsec_main 
################################################################
##                                                            ##
##  CHIPSEC: Platform Hardware Security Assessment Framework  ##
##                                                            ##
################################################################
[CHIPSEC] Version 1.5.10
[CHIPSEC] Arguments: 

ERROR: Message: "Cannot find chipsec.ko module"
> sudo ./result/bin/chipsec_util uefi var-list

################################################################
##                                                            ##
##  CHIPSEC: Platform Hardware Security Assessment Framework  ##
##                                                            ##
################################################################
[CHIPSEC] Version : 1.5.10
[CHIPSEC] OS      : Linux 5.11.8 #1-NixOS SMP Sat Mar 20 09:51:14 UTC 2021 x86_64
[CHIPSEC] Python  : 3.8.8 (64-bit)

ERROR: Message: "Cannot find chipsec.ko module"
```
