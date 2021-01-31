From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: added dev libraries for the emulator
Date: Sun, 31 Jan 2021 20:52:28 +0000
Message-ID: <111492.c770448879@nixpkgs.nixlore.dev>
In-Reply-To: <111492@nixpkgs.nixlore.dev>
References: <111492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111492#issuecomment-770448879
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RobinKrom Please rebase with master (it is not using the latest changes from #111187).

Also, can you give me some instructions on how to test this? I am having some issues with `adb` while running the project:

```
~/Projects/nixpkgs/test_project flutter_addition_emulator_dependencies*
❯ ../result/bin/flutter run
Unable to run "adb", check your Android SDK installation and ANDROID_SDK_ROOT environment variable:
/nix/store/ddxr87zcd1l2hzfginpaclm4ablzx0wk-platform-tools-29.0.6/libexec/android-sdk/platform-tools/adb
```

I think those `adb` issues may be related on how the emulator doesn't start, so maybe fixing them in this PR is the way to go.
