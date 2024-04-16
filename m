From: "patmuk" <patmuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Tue, 16 Apr 2024 13:29:12 +0000
Message-ID: <243448.c2059098020@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2059098020
X-GitHub-Login: patmuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite the local installation I am still getting these errors:
```
Lexical or Preprocessor Issue (Xcode): 'UIKit/UIKit.h' file not found
clean_flutter/new_flutter/build/ios/Release-iphoneos/Flutter.framework/Headers/FlutterAppDelegate.h:7:8


Semantic Issue (Xcode): 'SecKeychainRef' is unavailable: not available on iOS
clean_flutter/new_flutter/build/ios/Release-iphoneos/Flutter.framework/Headers/FlutterAppDelegate.h:286:47
```

However, `open ios/Runner.xcworkspace` and running it in Xcode works.
@brokenpylons did you had similar problems to solve?
