From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: cleanup common-config after drop of 4.9
Date: Sat, 19 Nov 2022 03:31:32 +0000
Message-ID: <201845.c1320778480@nixpkgs.nixlore.dev>
In-Reply-To: <201845@nixpkgs.nixlore.dev>
References: <201845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201845#issuecomment-1320778480
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 6.0.Z the following options are unused:

```
warning: unused option: ANDROID
warning: unused option: DEBUG_INFO_BTF
warning: unused option: DEBUG_STACKOVERFLOW
warning: unused option: EXT4_ENCRYPTION
warning: unused option: F2FS_FS_ENCRYPTION
warning: unused option: INET_DIAG_DESTROY
warning: unused option: INET_MPTCP_DIAG
warning: unused option: INET_RAW_DIAG
warning: unused option: INET_TCP_DIAG
warning: unused option: INET_UDP_DIAG
warning: unused option: IO_STRICT_DEVMEM
warning: unused option: MODULE_ALLOW_BTF_MISMATCH
warning: unused option: RCU_PERF_TEST
```
