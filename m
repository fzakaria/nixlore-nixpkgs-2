From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Game Launcher repackaging
Date: Fri, 26 Aug 2022 20:29:36 +0000
Message-ID: <187960.c1228919697@nixpkgs.nixlore.dev>
In-Reply-To: <187960@nixpkgs.nixlore.dev>
References: <187960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960#issuecomment-1228919697
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing PR to draft status because I have encountered a major bug.  After sleeping and waking my machine, Heroic launches with a solid grey window and the following error output:
```console
[2:0827/073036.209940:ERROR:gpu_process_host.cc(966)] GPU process exited unexpectedly: exit_code=256
[2:0827/073036.278739:ERROR:gpu_process_host.cc(966)] GPU process exited unexpectedly: exit_code=256
[2:0827/073036.336030:ERROR:gpu_process_host.cc(966)] GPU process exited unexpectedly: exit_code=256
[2:0827/073036.355161:ERROR:gpu_process_host.cc(966)] GPU process exited unexpectedly: exit_code=256
[2:0827/073036.374824:ERROR:gpu_process_host.cc(966)] GPU process exited unexpectedly: exit_code=256
[2:0827/073036.394789:ERROR:gpu_process_host.cc(966)] GPU process exited unexpectedly: exit_code=256
[101:0827/073036.398425:ERROR:gpu_init.cc(486)] Passthrough is not supported, GL is disabled, ANGLE is
```

This appears to be a fairly common issue, and none of the suggested workarounds I have tried work.
- [Open upstream Electron bug report](https://github.com/electron/electron/issues/32317)
- [Electron Reddit thread](https://www.reddit.com/r/electronjs/comments/qdauhu/passthrough_is_not_supported_gl_is_disabled_angle/)
