From: "msackman" <msackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter 2.10.1 : non functioning `flutter devices`
Date: Sun, 10 Apr 2022 07:25:59 +0000
Message-ID: <167735.c1094205743@nixpkgs.nixlore.dev>
In-Reply-To: <167735@nixpkgs.nixlore.dev>
References: <167735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167735#issuecomment-1094205743
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to make clear it has nothing to do with android nixpkgs:
```console
# nix-shell -p '(import <nixos-unstable> {}).flutter'

[nix-shell:~/programming]$ which flutter
/nix/store/98ncvrvxg0h3fqlbd5j2fwqgjnwannx9-flutter-2.10.1/bin/flutter

[nix-shell:~/programming]$ flutter devices
Downloading package sky_engine...                                  617ms
Downloading flutter_patched_sdk tools...                         1,594ms
Downloading flutter_patched_sdk_product tools...                   999ms
Downloading linux-x64 tools...                                      4.9s
Downloading linux-x64/font-subset tools...                       1,094ms
Unable to run "adb", check your Android SDK installation and ANDROID_SDK_ROOT environment variable: /nix/store/0x985s7jimd0apnx7w35km3i9j76bqix-platform-tools-31.0.3/libexec/android-sdk/platform-tools/adb
```
