From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jetbrains: update IDEs to latest release
Date: Wed, 07 Dec 2022 14:39:02 +0000
Message-ID: <201931.c1341063210@nixpkgs.nixlore.dev>
In-Reply-To: <201931@nixpkgs.nixlore.dev>
References: <201931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201931#issuecomment-1341063210
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
codesign -dv --verbose ./results/jetbrains.goland/Applications/Goland.app
Executable=/nix/store/asv0wn3aq57rcczmyn9piaq308ja4ph8-goland-2022.3/Applications/Goland.app/Contents/MacOS/goland
Identifier=com.jetbrains.goland
Format=app bundle with Mach-O universal (x86_64 arm64)
CodeDirectory v=20500 size=928 flags=0x10000(runtime) hashes=18+7 location=embedded
Signature size=9062
Authority=Developer ID Application: JetBrains s.r.o. (2ZEFAR8TH3)
Authority=Developer ID Certification Authority
Authority=Apple Root CA
Timestamp=Nov 29, 2022 at 12:00:47 AM
Info.plist entries=30
TeamIdentifier=2ZEFAR8TH3
Runtime Version=12.3.0
Sealed Resources version=2 rules=13 files=1176
Internal requirements count=1 size=180
```
vs
```
Executable=/nix/store/nb337y2xk0jwncrqz309a6r26yr2yp40-gateway-2022.3/Applications/JetBrains Gateway.app/Contents/MacOS/gateway
Identifier=com.jetbrains.gateway
Format=app bundle with Mach-O universal (x86_64 arm64)
CodeDirectory v=20500 size=929 flags=0x10000(runtime) hashes=18+7 location=embedded
Signature size=9062
Authority=Developer ID Application: JetBrains s.r.o. (2ZEFAR8TH3)
Authority=Developer ID Certification Authority
Authority=Apple Root CA
Timestamp=Nov 30, 2022 at 9:34:18 AM
Info.plist entries=30
TeamIdentifier=2ZEFAR8TH3
Runtime Version=12.3.0
Sealed Resources version=2 rules=13 files=408
Internal requirements count=1 size=184
```

I see JB Gateway in Settings -> Privacy and Security  -> Security and it says `"JetBrains Gateway" was blocked from use because it is not from an identified developer.`
