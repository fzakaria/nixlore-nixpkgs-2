From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add 6.1
Date: Mon, 12 Dec 2022 12:01:37 +0000
Message-ID: <205732.c1346351352@nixpkgs.nixlore.dev>
In-Reply-To: <205732@nixpkgs.nixlore.dev>
References: <205732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205732#issuecomment-1346351352
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following kernel modules need attention, but it shouldn't hold up this PR:

```
┃ ⚠︎ rtl8189es-6.1-2022-08-30 failed with exit code 2 after ⏱︎ 1m12s
┃ ⚠︎ rtl8812au-6.1-unstable-2022-08-22 failed with exit code 2 after ⏱︎ 31s
┃ ⚠︎ rtl8723ds-6.1-unstable-2022-10-20 failed with exit code 2 after ⏱︎ 26s
┃ ⚠︎ ddcci-driver-6.1-0.4.2 failed with exit code 2 after ⏱︎ 6s
┃ ⚠︎ lttng-modules-6.1-2.13.4 failed with exit code 2 after ⏱︎ 46s
┃ ⚠︎ ena-2.8.0-6.1 failed with exit code 2 after ⏱︎ 3s
┃ ⚠︎ apfs-unstable-2022-08-15-6.1 failed with exit code 2 after ⏱︎ 30s
┃ ⚠︎ rtl88x2bu-6.1-unstable-2022-08-18 failed with exit code 2 after ⏱︎ 30s
┃ ⚠︎ rtl8814au-6.1-unstable-2022-08-18 failed with exit code 2 after ⏱︎ 28s
┃ ⚠︎ rtl8821cu-6.1-unstable-2022-05-07 failed with exit code 2 after ⏱︎ 30s
┃ ⚠︎ rtl8189fs-6.1-2022-05-20 failed with exit code 2 after ⏱︎ 1m11s
┃ ⚠︎ rtl8821ce-6.1-unstable-2022-06-01 failed with exit code 2 after ⏱︎ 29s
┃ ⚠︎ rtl8821au-6.1-unstable-2022-08-22 failed with exit code 2 after ⏱︎ 31s
┃ ⚠︎ evdi-1.12.0 failed with exit code 2 after ⏱︎ 26s
┃ ⚠︎ VirtualBox-GuestAdditions-6.1.40-6.1 failed with exit code 2 after ⏱︎ 38s
┃ ⚠︎ mba6x_bl-unstable-2016-12-08 failed with exit code 2 after ⏱︎ 3s
```

Usually I go through and look for updates / patches, write them if they're simple, and otherwise mark the modules broken, but I'm not sure I'll have time to do that for this one.
