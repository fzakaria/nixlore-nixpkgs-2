From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Android: SDK Tools is deprecated. Switch to cmdline-tools instead
Date: Thu, 21 Apr 2022 20:59:43 +0000
Message-ID: <169634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169634
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Android SDK Tools have been deprecated for a while: https://developer.android.com/studio/releases/sdk-tools

`androidEnv.composeAndroidPackages` should migrate to using the `cmdline-tools` package for the latest in Android development. This should also fix `flutter doctor` not finding the Android tools.

@miallo
@SuperSandro2000
@numinit

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169634
