From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] aflplusplus: 2.64c -> 4.05c
Date: Tue, 07 Feb 2023 21:01:38 +0000
Message-ID: <211189.c1421443769@nixpkgs.nixlore.dev>
In-Reply-To: <211189@nixpkgs.nixlore.dev>
References: <211189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211189#issuecomment-1421443769
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been hacking at this at https://github.com/Mindavi/nixpkgs/tree/aflplusplus/4.05c and made some nice progress. But still a lot is not working yet.

Test indicates this:

```
aflplusplus> [*] Testing: qemu_mode                                                                                 
aflplusplus> [-] qemu_mode is not compiled, cannot test                                                             
aflplusplus> [*] Testing: frida_mode                                                                                
aflplusplus> [-] frida_mode is not compiled, cannot test                                                            
aflplusplus> [*] Testing: unicorn_mode                                                                              
aflplusplus> [-] unicorn_mode is not compiled, cannot test                                                          
aflplusplus> [*] Testing: custom mutator                                                                            
```

LTO is now working though :)
