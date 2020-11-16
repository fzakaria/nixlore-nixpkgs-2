From: "djmaze" <djmaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack crashes intermittently
Date: Mon, 16 Nov 2020 21:33:08 +0000
Message-ID: <98245.c728341945@nixpkgs.nixlore.dev>
In-Reply-To: <98245@nixpkgs.nixlore.dev>
References: <98245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98245#issuecomment-728341945
X-GitHub-Login: djmaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here since I upgraded to 20.09 yesterday (`.electron-wrapp` is element-desktop). 

```bash
$ dmesg | grep segfault
[28494.389639] .electron-wrapp[18396]: segfault at 18 ip 00007f01ee5d2460 sp 00007ffdf2851958 error 4 in libgtk-3.so.0.2404.17[7f01ee3ce000+35b000]
[29995.025882] .electron-wrapp[19914]: segfault at 18 ip 00007fd9110da460 sp 00007fff4997a748 error 4 in libgtk-3.so.0.2404.17[7fd910ed6000+35b000]
[44051.881705] .electron-wrapp[12143]: segfault at 18 ip 00007faf031dc460 sp 00007ffd82d8e6c8 error 4 in libgtk-3.so.0.2404.17[7faf02fd8000+35b000]
[44645.434741] .electron-wrapp[23153]: segfault at 18 ip 00007f5ff3c71460 sp 00007ffc9222bfa8 error 4 in libgtk-3.so.0.2404.17[7f5ff3a6d000+35b000]
[54613.264372] .electron-wrapp[1170]: segfault at 18 ip 00007fda050ca460 sp 00007fffd7405678 error 4 in libgtk-3.so.0.2404.17[7fda04ec6000+35b000]
[61941.284581] .electron-wrapp[14655]: segfault at 18 ip 00007f53b1bcb460 sp 00007ffc1528fd38 error 4 in libgtk-3.so.0.2404.17[7f53b19c7000+35b000]
[68094.235122] teams[7790]: segfault at 18 ip 00007f3af3439460 sp 00007ffcde6676f8 error 4 in libgtk-3.so.0.2404.17[7f3af3235000+35b000]
[68615.769614] mattermost-desk[7357]: segfault at 18 ip 00007fa1fe1a6460 sp 00007ffcc556c178 error 4 in libgtk-3.so.0.2404.17[7fa1fdfa2000+35b000]
```
