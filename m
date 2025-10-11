From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `androidenv.emulateApp` does not install required package
Date: Sat, 11 Oct 2025 09:42:14 +0000
Message-ID: <187853.c3393117491@nixpkgs.nixlore.dev>
In-Reply-To: <187853@nixpkgs.nixlore.dev>
References: <187853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187853#issuecomment-3393117491
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@l0b0](https://github.com/l0b0), I cannot reproduce, has it been fixed by [#213871](https://github.com/NixOS/nixpkgs/pull/213871) ?

What did you actually try? I was able to reproduce with the latest nixpkgs and latest version of the app. To reproduce:

1. Create [default.nix](https://github.com/user-attachments/files/22863196/default.nix.txt)
2. Download the latest APK: `apkeep -a securecomputing.devices.android.controller .`
3. `./result/bin/run-test-emulator`

Result:

```
Looking for a free TCP port in range 5554-5584
We have a free TCP port: 5554
[=======================================] 100% Fetch remote repository...       
Error: Package path is not valid. Valid system image paths are:
null
```
