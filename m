From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flutter: 3.0.4 -> 3.3.3, flutter.dart: 2.17.5 -> 2.18.2, add a flutter2 package for "legacy" dependents
Date: Fri, 09 Sep 2022 12:49:54 +0000
Message-ID: <189338.c1241937743@nixpkgs.nixlore.dev>
In-Reply-To: <189338@nixpkgs.nixlore.dev>
References: <189338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189338#issuecomment-1241937743
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/189338/commits/f6f07a86ff9fd063b6c7d76199ca0fa113d3fdb2 I added a removed `import 'cache.dart'` back in after it was previously removed in the PR for flutter 3.0.0 because substituting `Cache.flutterRoot!` with `globals.fsUtils.homeDirPath!, '.cache', 'flutter',` doesn't work directly because it results in a too long argument list. Leaving it as is works for `flutter create` and `flutter run` though 😅
