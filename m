From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.keymap.qwertz fails on aarch64-linux
Date: Sat, 27 Nov 2021 18:12:03 +0000
Message-ID: <147294.c980779295@nixpkgs.nixlore.dev>
In-Reply-To: <147294@nixpkgs.nixlore.dev>
References: <147294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147294#issuecomment-980779295
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like its random which one symbol fails

https://hydra.nixos.org/build/159750551/nixlog/8
```
machine # [   33.872518] root[1121]: testReader: FAIL: Expected '@|{[]}' but got 'q|{[]}'.
```

https://hydra.nixos.org/build/159733263/nixlog/17
```
machine # [   26.037142] root[1041]: testReader: FAIL: Expected '@|{[]}' but got '@|{[]0'.
```

azerty fails sometimes too 
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.keymap.azerty.aarch64-linux
https://hydra.nixos.org/build/159749753/nixlog/8
```
machine # [   30.188818] root[1143]: testReader: FAIL: Expected 'az' but got 'æ«'.
```
