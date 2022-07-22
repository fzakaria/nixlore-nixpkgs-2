From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dumped core when building llvm and git packages
Date: Fri, 22 Jul 2022 00:17:13 +0000
Message-ID: <139639.c1192051177@nixpkgs.nixlore.dev>
In-Reply-To: <139639@nixpkgs.nixlore.dev>
References: <139639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139639#issuecomment-1192051177
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same
```
***lots of these***
 systemd-coredump[3988705]: [🡕] Process 3988598 (llc) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1965-3988673-0.service: Deactivated successfully.
 systemd[1]: systemd-coredump@1970-3988707-0.service: Deactivated successfully.
 systemd-coredump[3988728]: Resource limits disable core dumping for process 3988674 (llc).
 systemd-coredump[3988728]: [🡕] Process 3988674 (llc) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1969-3988711-0.service: Deactivated successfully.
 systemd-coredump[3988701]: Resource limits disable core dumping for process 3988585 (llc).
 systemd-coredump[3988754]: Resource limits disable core dumping for process 3988689 (llc).
 systemd-coredump[3988701]: [🡕] Process 3988585 (llc) of user 30012 dumped core.
 systemd-coredump[3988754]: [🡕] Process 3988689 (llc) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1964-3988672-0.service: Deactivated successfully.
 systemd[1]: systemd-coredump@1975-3988721-0.service: Deactivated successfully.
 systemd-coredump[3988750]: Resource limits disable core dumping for process 3988658 (llc).
 systemd-coredump[3988750]: [🡕] Process 3988658 (llc) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1974-3988720-0.service: Deactivated successfully.
 systemd[1]: Started Process Core Dump (PID 3989358/UID 0).
 systemd-coredump[3989451]: Resource limits disable core dumping for process 3989343 (llvm-re
 systemd-coredump[3989451]: [🡕] Process 3989343 (llvm-readobj) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1976-3989358-0.service: Deactivated successfully.
 systemd[1]: Started Process Core Dump (PID 3989943/UID 0).
 systemd[1]: Started Process Core Dump (PID 3989956/UID 0).
 systemd-coredump[3990024]: Resource limits disable core dumping for process 3989902 (llvm-ob
 systemd-coredump[3990024]: [🡕] Process 3989902 (llvm-objdump) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1977-3989943-0.service: Deactivated successfully.
 systemd-coredump[3990035]: Resource limits disable core dumping for process 3989907 (llvm-ob
 systemd-coredump[3990035]: [🡕] Process 3989907 (llvm-objdump) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1978-3989956-0.service: Deactivated successfully.
 systemd[1]: Started Process Core Dump (PID 3990869/UID 0).
 systemd-coredump[3990919]: Resource limits disable core dumping for process 3990821 (opt).
 systemd-coredump[3990919]: [🡕] Process 3990821 (opt) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1979-3990869-0.service: Deactivated successfully.
 systemd[1]: Started Process Core Dump (PID 3991768/UID 0).
 systemd-coredump[3991835]: Resource limits disable core dumping for process 3991736 (opt).
 systemd-coredump[3991835]: [🡕] Process 3991736 (opt) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1980-3991768-0.service: Deactivated successfully.
 systemd[1]: Started Process Core Dump (PID 3992484/UID 0).
 systemd-coredump[3992531]: Resource limits disable core dumping for process 3992392 (llvm-tb
 systemd-coredump[3992531]: [🡕] Process 3992392 (llvm-tblgen) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1981-3992484-0.service: Deactivated successfully.
 systemd[1]: Started Process Core Dump (PID 3997429/UID 0).
 systemd-coredump[3997514]: Resource limits disable core dumping for process 3997378 (opt).
 systemd-coredump[3997514]: [🡕] Process 3997378 (opt) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1982-3997429-0.service: Deactivated successfully.
 systemd[1]: Started Process Core Dump (PID 3998520/UID 0).
 systemd[1]: Started Process Core Dump (PID 3998523/UID 0).
 systemd[1]: Started Process Core Dump (PID 3998525/UID 0).
 systemd-coredump[3998575]: Resource limits disable core dumping for process 3998503 (opt).
 systemd-coredump[3998575]: [🡕] Process 3998503 (opt) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1983-3998520-0.service: Deactivated successfully.
 systemd-coredump[3998585]: Resource limits disable core dumping for process 3998513 (opt).
 systemd-coredump[3998584]: Resource limits disable core dumping for process 3998504 (opt).
 systemd-coredump[3998584]: [🡕] Process 3998504 (opt) of user 30012 dumped core.
 systemd-coredump[3998585]: [🡕] Process 3998513 (opt) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1984-3998523-0.service: Deactivated successfully.
 systemd[1]: systemd-coredump@1985-3998525-0.service: Deactivated successfully.
 systemd[1]: Started Process Core Dump (PID 4000912/UID 0).
 systemd-coredump[4000963]: Resource limits disable core dumping for process 4000857 (llvm-lt
 systemd-coredump[4000963]: [🡕] Process 4000857 (llvm-lto2) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1986-4000912-0.service: Deactivated successfully.
 systemd[1]: Started Process Core Dump (PID 4001089/UID 0).
 systemd-coredump[4001109]: Resource limits disable core dumping for process 4001046 (opt).
 systemd-coredump[4001109]: [🡕] Process 4001046 (opt) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1987-4001089-0.service: Deactivated successfully.
 systemd[1]: Started Process Core Dump (PID 4001397/UID 0).
 systemd-coredump[4001492]: Resource limits disable core dumping for process 4001352 (opt).
 systemd-coredump[4001492]: [🡕] Process 4001352 (opt) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1988-4001397-0.service: Deactivated successfully.
 systemd[1]: Started Process Core Dump (PID 4012190/UID 0).
 systemd-coredump[4012261]: Resource limits disable core dumping for process 4012158 (opt).
 systemd-coredump[4012261]: [🡕] Process 4012158 (opt) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1989-4012190-0.service: Deactivated successfully.
 systemd[1]: Started Process Core Dump (PID 4022640/UID 0).
 systemd-coredump[4022698]: Resource limits disable core dumping for process 4022405 (opt).
 systemd-coredump[4022698]: [🡕] Process 4022405 (opt) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1990-4022640-0.service: Deactivated successfully.
 systemd[1]: Started Process Core Dump (PID 4034184/UID 0).
 systemd-coredump[4034259]: Resource limits disable core dumping for process 4034142 (llvm-lt
 systemd-coredump[4034259]: [🡕] Process 4034142 (llvm-lto2) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1991-4034184-0.service: Deactivated successfully.
 systemd[1]: Started Process Core Dump (PID 4034393/UID 0).
 systemd-coredump[4034424]: Resource limits disable core dumping for process 4034354 (llvm-lt
 systemd-coredump[4034424]: [🡕] Process 4034354 (llvm-lto2) of user 30012 dumped core.
 systemd[1]: systemd-coredump@1992-4034393-0.service: Deactivated successfully.
 ```
 
 output of `coredumpctl list`
 https://gist.github.com/Artturin/4b8d1da834c860d385bebfbb78c00289
