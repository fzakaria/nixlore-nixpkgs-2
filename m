From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should dart and cache be made available when installing Flutter?
Date: Tue, 20 Oct 2020 14:34:32 +0000
Message-ID: <98405.c712898737@nixpkgs.nixlore.dev>
In-Reply-To: <98405@nixpkgs.nixlore.dev>
References: <98405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98405#issuecomment-712898737
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into a new issue now though: flutter says that it cannot run adb
`Unable to run "adb", check your Android SDK installation and ANDROID_SDK_ROOT environment variable: /nix/store/8axzrmsm5c2mnckdm581r23nyfj4g9m7-androidsdk/libexec/android-sdk/platform-tools/adb`

even though it's there:
```
/nix/store/8axzrmsm5c2mnckdm581r23nyfj4g9m7-androidsdk/libexec/android-sdk/platform-tools/adb --version
Android Debug Bridge version 1.0.41
Version 29.0.6-6198805
Installed as /nix/store/ypvhjd74az2dm51zcwvs41y5jfnpy6h6-platform-tools-29.0.6/libexec/android-sdk/platform-tools/adb
```
Could it be a wrong adb version?
At this point I'm seriously considering just setting up a VM with android studio for the time being :sweat_smile: I've been trying to setup my environment since friday :/
