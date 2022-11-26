From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop Qt 5.12 and 5.14
Date: Sat, 26 Nov 2022 10:16:09 +0000
Message-ID: <201765.c1328019626@nixpkgs.nixlore.dev>
In-Reply-To: <201765@nixpkgs.nixlore.dev>
References: <201765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201765#issuecomment-1328019626
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing a quick audit on the remaining packages that don't build with 5.15:

| Package | Dead | Notes |
|-|-|-|
| `boomerang` | [very](https://github.com/BoomerangDecompiler/boomerang) ||
| `fontmatrix` | [basically](https://github.com/fontmatrix/fontmatrix) ||
| `foxitreader` | ? | can't fetch the source, package hasn't been updated for over a year |
| `kexi` | [basically](https://invent.kde.org/office/kexi) ||
| `olive-editor` | ? | upstream is [active](https://github.com/olive-editor/olive), but last numbered release in 2019 - update to unstable? |
| `pulseview` | ? | deadness of upstream needs confirmation |
| `quiterss` | [yes](https://github.com/QuiteRSS/quiterss/commits/master) | builds on 5.15 but segfaults on startup |
| `swift-im` | [very](https://github.com/swift/swift/) ||
| `tony` | [very](https://code.soundsoftware.ac.uk/projects/tony/repository) ||
