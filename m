From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-tui: 0.5.0 -> 0.6.0
Date: Mon, 03 Oct 2022 13:28:57 +0000
Message-ID: <194209.c1265442151@nixpkgs.nixlore.dev>
In-Reply-To: <194209@nixpkgs.nixlore.dev>
References: <194209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194209#issuecomment-1265442151
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like unit tests fail on `x86_64-darwin`:
```
       > Summarizing 1 Failure:
       >   [FAIL] network disconnect [It] get disconnect options
       >   /private/tmp/nix-build-podman-tui-0.6.0.drv-0/source/ui/networks/netdialogs/disconnect_test.go:128
       >
       > Ran 24 of 25 Specs in 0.071 seconds
       > FAIL! -- 23 Passed | 1 Failed | 0 Pending | 1 Skipped
       > --- FAIL: TestNetdialogs (0.07s)
       > FAIL
       > FAIL      github.com/containers/podman-tui/ui/networks/netdialogs 0.166s
       > FAIL
```
