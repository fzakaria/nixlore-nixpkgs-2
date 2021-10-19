From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.afdko:_disable_broken_test_afte?= =?utf-8?q?r_ufonormalizer-0.6.1_=E2=80=A6?=
Date: Tue, 19 Oct 2021 17:03:00 +0000
Message-ID: <142230.c946922905@nixpkgs.nixlore.dev>
In-Reply-To: <142230@nixpkgs.nixlore.dev>
References: <142230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142230#issuecomment-946922905
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm actually have you tried something like (see <https://github.com/adobe-type-tools/afdko/issues/1418#issuecomment-944297946>):
```nix
  preCheck = ''
    find tests -name layerinfo.plist | xargs rm
  '';
```
