From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: 5.3.3 -> 6.2.0
Date: Sat, 31 Oct 2020 19:01:39 +0000
Message-ID: <99304.c719974193@nixpkgs.nixlore.dev>
In-Reply-To: <99304@nixpkgs.nixlore.dev>
References: <99304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99304#issuecomment-719974193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 99304` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nncp

🤔
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/wjl59hzishz8f8wil6d879irgw5wpi4z-nncp-5.4.1.tar.xz
source root is nncp-5.4.1
setting SOURCE_DATE_EPOCH to timestamp 1601240742 of file nncp-5.4.1/THANKS
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
[32mredo  [1mall[m
[32mredo    [1mbin/all[m
[32mredo      [1mbin/nncp-bundle[m
[32mredo        [1mgopath[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/nice.go[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/pkt_test.go[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/sortbynice.go[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/toss.go[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/toss_test.go[m

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

redo 18 all bin/all bin/nncp-bundle                                   

                                                                      
[32mredo      [1mbin/nncp-call[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/tx_test.go[m
[32mredo      [1mbin/nncp-caller[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/cfg.go[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/ctx.go[m
[32mredo      [1mbin/nncp-cfgenc[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/chunked.go[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/lockdir.go[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/nice_test.go[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/nncp.go[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/node.go[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/pipe.go[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/pkt.go[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/progress.go[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/sp.go[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/tmp.go[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/tx.go[m
[32mredo        [1msrc/go.cypherpunks.ru/nncp/v5/via.go[m
[32mredo      [1mbin/nncp-cfgmin[m
[32mredo      [1mbin/nncp-cfgnew[m
[32mredo      [1mbin/nncp-check[m

redo 77 all bin/all bin/nncp-check                                    

redo 77 all bin/all bin/nncp-check                                    

redo 77 all bin/all bin/nncp-check                                    

redo 77 all bin/all bin/nncp-check                                    

redo 77 all bin/all bin/nncp-check                                    

redo 77 all bin/all bin/nncp-check                                    

redo 77 all bin/all bin/nncp-check                                    

redo 77 all bin/all bin/nncp-check                                    

redo 77 all bin/all bin/nncp-check                                    

redo 77 all bin/all bin/nncp-check                                    

redo 77 all bin/all bin/nncp-check                                    

                                                                      
[32mredo      [1mbin/nncp-daemon[m
[32mredo      [1mbin/nncp-exec[m
[32mredo      [1mbin/nncp-file[m

redo 93 all bin/all bin/nncp-file                                     

redo 93 all bin/all bin/nncp-file                                     

redo 93 all bin/all bin/nncp-file                                     

                                                                      
[32mredo      [1mbin/nncp-freq[m

redo 96 all bin/all bin/nncp-freq                                     

redo 96 all bin/all bin/nncp-freq                                     

redo 96 all bin/all bin/nncp-freq                                     

redo 96 all bin/all bin/nncp-freq                                     

redo 96 all bin/all bin/nncp-freq                                     

redo 96 all bin/all bin/nncp-freq                                     

redo 96 all bin/all bin/nncp-freq                                     

redo 96 all bin/all bin/nncp-freq                                     

redo 96 all bin/all bin/nncp-freq                                     

redo 96 all bin/all bin/nncp-freq                                     

redo 96 all bin/all bin/nncp-freq                                     

redo 96 all bin/all bin/nncp-freq                                     

redo 96 all bin/all bin/nncp-freq                                     

redo 96 all bin/all bin/nncp-freq                                     

redo 96 all bin/all bin/nncp-freq                                     

                                                                      
[32mredo      [1mbin/nncp-log[m
[32mredo      [1mbin/nncp-pkt[m
[32mredo      [1mbin/nncp-reass[m
[32mredo      [1mbin/nncp-rm[m

redo 108 all bin/all bin/nncp-rm                                      

redo 108 all bin/all bin/nncp-rm                                      

redo 108 all bin/all bin/nncp-rm                                      

redo 108 all bin/all bin/nncp-rm                                      

redo 108 all bin/all bin/nncp-rm                                      

redo 108 all bin/all bin/nncp-rm                                      

redo 108 all bin/all bin/nncp-rm                                      

redo 108 all bin/all bin/nncp-rm                                      

redo 108 all bin/all bin/nncp-rm                                      

redo 108 all bin/all bin/nncp-rm                                      

redo 108 all bin/all bin/nncp-rm                                      

redo 108 all bin/all bin/nncp-rm                                      

redo 108 all bin/all bin/nncp-rm                                      

redo 108 all bin/all bin/nncp-rm                                      

                                                                      
[32mredo      [1mbin/nncp-stat[m
[32mredo      [1mbin/nncp-toss[m
[32mredo      [1mbin/nncp-xfer[m

redo 123 all bin/all                                                  

                                                                      

redo 124 all                                                          

                                                                      
@nix { "action": "setPhase", "phase": "installPhase" }
installing
[33mredo: [1minstall: exists and not marked as generated; not redoing.[m
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
strip is /nix/store/1h9ivag16gyysxjgfwq5dfk8w6g246g7-cctools-binutils-darwin-949.0.1/bin/strip
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
find: '/nix/store/4dmklqq1j5l5b0abjlxayf42l6kf6sxs-nncp-5.4.1': No such file or directory
```
