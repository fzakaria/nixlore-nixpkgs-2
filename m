From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable amd_pstate
Date: Sun, 23 Oct 2022 16:13:09 +0000
Message-ID: <197295.c1288146271@nixpkgs.nixlore.dev>
In-Reply-To: <197295@nixpkgs.nixlore.dev>
References: <197295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197295#issuecomment-1288146271
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fufexan, well, I enabled it with `kernelParams = [ "amd_pstate.enable=1" "amd_pstate.shared_mem=1" ];`

```
> cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_driver    Sun 23 Oct 2022 11:11:29 AM CDT
amd-pstate
```
