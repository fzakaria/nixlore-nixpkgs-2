From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinentry-mac: 0.9.4 -> 1.1.1.1
Date: Tue, 16 Aug 2022 16:41:10 +0000
Message-ID: <176203.c1216885939@nixpkgs.nixlore.dev>
In-Reply-To: <176203@nixpkgs.nixlore.dev>
References: <176203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176203#issuecomment-1216885939
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no complete open source ibtool replacement that I'm aware of. There's xib2nib, but it doesn't work for pinentry_mac:

```
       > Unhandled attribute:/document/objects/window/point:canvasLocation:x:71
       > Unhandled attribute:/document/objects/window/point:canvasLocation:y:-49
       > Unhandled node:/document/objects/customFormatter:(null)
       > Unhandled attribute:/document/objects/customFormatter:(null):customClass:PassphraseLengthFormatter
       > Unhandled node:/document/resources:(null)
       > Unhandled node:/document/resources/image:(null)
       > Unhandled attribute:/document/resources/image:(null):name:Icon
       > Unhandled attribute:/document/resources/image:(null):width:512
       > Unhandled attribute:/document/resources/image:(null):height:512
       > /nix/store/cm4394z3j2kmcbn3ajhyv2jmb4k3jfmj-stdenv-darwin/setup: line 96: 75124 Segmentation fault: 11  xib2nib Pinentry.xib Pinentry.nib
```
