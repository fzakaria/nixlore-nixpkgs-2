From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: fixup, older npm + disable stripDebug
Date: Sun, 26 Mar 2023 21:04:11 +0000
Message-ID: <220246.c1484223611@nixpkgs.nixlore.dev>
In-Reply-To: <220246@nixpkgs.nixlore.dev>
References: <220246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220246#issuecomment-1484223611
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos test fails locally
here are the only useful bits i could find from the logs

```
machine # [   24.324826] plausible-start[894]: Crash dump is being written to: erl_crash.dump...done
machine # [   24.338008] systemd[1]: plausible.service: Main process exited, code=exited, status=1/FAILURE
machine # [   24.338719] systemd[1]: plausible.service: Failed with result 'exit-code'.
```
