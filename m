From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: Enable BTF
Date: Mon, 16 Aug 2021 18:33:18 +0000
Message-ID: <127922.c899729228@nixpkgs.nixlore.dev>
In-Reply-To: <127922@nixpkgs.nixlore.dev>
References: <127922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127922#issuecomment-899729228
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux 5.10 and linux 5.12 fail to configure with this option.

Please have a look.

```
error: builder for '/nix/store/dn8bf57symyrsna58kvz6nlml76jn3c3-linux-config-5.10.57.drv' failed with exit code 255;                                                                                                
       last 10 log lines:                                                                                                                                                                                           
       > warning: unused option: INET_RAW_DIAG                                                                                                                                                                      
       > warning: unused option: INET_TCP_DIAG                                                                                                                                                                      
       > warning: unused option: INET_UDP_DIAG                                                                                                                                                                      
       > warning: unused option: RCU_PERF_TEST                                                                                                                                                                      
       > warning: unused option: SECURITY_WRITABLE_HOOKS                                                                                                                                                            
       > warning: option not set correctly: STRICT_DEVMEM (wanted 'y', got 'n')
       > warning: unused option: XEN_SCRUB_PAGES
       > warning: unused option: XEN_SELFBALLOONING
       > warning: unused option: XEN_STUB
       > warning: unused option: XEN_TMEM
       For full logs, run 'nix log /nix/store/dn8bf57symyrsna58kvz6nlml76jn3c3-linux-config-5.10.57.drv'.
error: builder for '/nix/store/jgaja973qf0jbs9myjwl29k5r3jh3i2z-linux-config-5.12.19.drv' failed with exit code 255;
       last 10 log lines:
       > warning: unused option: INET_RAW_DIAG
       > warning: unused option: INET_TCP_DIAG
       > warning: unused option: INET_UDP_DIAG
       > warning: unused option: RCU_PERF_TEST
       > warning: unused option: SECURITY_WRITABLE_HOOKS
       > warning: option not set correctly: STRICT_DEVMEM (wanted 'y', got 'n')
       > warning: unused option: XEN_SCRUB_PAGES
       > warning: unused option: XEN_SELFBALLOONING
       > warning: unused option: XEN_STUB
       > warning: unused option: XEN_TMEM
       For full logs, run 'nix log /nix/store/jgaja973qf0jbs9myjwl29k5r3jh3i2z-linux-config-5.12.19.drv'.
```
