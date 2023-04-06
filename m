From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: 1.7.3331 -> 1.7.4554
Date: Thu, 06 Apr 2023 23:48:05 +0000
Message-ID: <219156.c1499766387@nixpkgs.nixlore.dev>
In-Reply-To: <219156@nixpkgs.nixlore.dev>
References: <219156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219156#issuecomment-1499766387
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue mentioned still exists. Now it segfaults, instead of getting stuck.
```
*************** Unhandled SIGSEGV at 0x540361ac ***************
  0x00000000d39413 _ZN12CrashHandlerL18CrashSignalHandlerEiP9siginfo_tPv
  0x00000000d5917e _ZL24SysPageFaultSignalFilteriP9siginfo_tPv
  0x007fa736a3dbef
  0x000000540361ac
```

Still, the keybind to do that is unmapped by default, so I don't know how big of a deal it is.

EDIT: The issue has been solved upstream.
