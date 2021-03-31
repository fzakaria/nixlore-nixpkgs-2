From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter 1.22.4 -> 2.0.3, dart 2.10.5 -> 2.12.2
Date: Wed, 31 Mar 2021 23:52:51 +0000
Message-ID: <117116.c811538185@nixpkgs.nixlore.dev>
In-Reply-To: <117116@nixpkgs.nixlore.dev>
References: <117116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117116#issuecomment-811538185
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which things besides hover are broken?

Just see my tests, `flutter build apk` is broken, `flutter run` also seems to not be working (this last one maybe is the lack of an connected Android device in my system, since adb itself works fine).
