From: "anilanar" <anilanar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: 2.3.2 -> 3.4.1
Date: Tue, 27 Dec 2022 16:46:54 +0000
Message-ID: <204005.c1366038379@nixpkgs.nixlore.dev>
In-Reply-To: <204005@nixpkgs.nixlore.dev>
References: <204005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204005#issuecomment-1366038379
X-GitHub-Login: anilanar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the app, logged in. At some point, I wanted to change the project directory, so I clicked a button that was going to open a file picker. It crashed. Now I cannot open `unityhub` anymore, it crashes with a gpu related error:

```
[162555:1227/174555.154527:ERROR:gpu_process_host.cc(974)] GPU process exited unexpectedly: exit_code=256
[162555:1227/174555.354212:ERROR:gpu_process_host.cc(974)] GPU process exited unexpectedly: exit_code=256
[162555:1227/174555.536978:ERROR:gpu_process_host.cc(974)] GPU process exited unexpectedly: exit_code=256
[162555:1227/174555.680980:ERROR:gpu_process_host.cc(974)] GPU process exited unexpectedly: exit_code=256
[162555:1227/174555.804655:ERROR:gpu_process_host.cc(974)] GPU process exited unexpectedly: exit_code=256
[162555:1227/174555.934669:ERROR:gpu_process_host.cc(974)] GPU process exited unexpectedly: exit_code=256
[162729:1227/174555.939717:ERROR:gpu_init.cc(481)] Passthrough is not supported, GL is disabled, ANGLE is 
```

Not sure if this is reproducible by others or a problem on my end.
