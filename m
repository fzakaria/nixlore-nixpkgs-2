From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentabletdriver: 0.5.0 -> 0.5.1
Date: Thu, 04 Feb 2021 14:57:30 +0000
Message-ID: <111848.c773371281@nixpkgs.nixlore.dev>
In-Reply-To: <111848@nixpkgs.nixlore.dev>
References: <111848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111848#issuecomment-773371281
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> hash mismatch in fixed-output derivation '/nix/store/4m89ipqhi822907h8354k5wj2vgjgqsb-OpenTabletDriver.deb':                                                                                  wanted: sha256:0c2kyilj440if0qlqdlymzk299x5whbyx1daxmr6ic96l67ssjdw                                                                                                                         got:    sha256:16a1rr0yxra1dhwysbbfgsxpigh2jhjlsl7r28dgp8qcxncck7wg                                                                                                                       cannot build derivation '/nix/store/56w0p9m0dhbvnmhqb3ff8wsy09kglj4k-OpenTabletDriver-0.5.1.drv': 1 dependencies couldn't be built                                                          cannot build derivation '/nix/store/4pizbmyllha200jg5hdr7aq8zyxri4dx-review-shell.drv': 1 dependencies couldn't be built
> ```

Strange, seems like the hash really changed between yesterday and today. Well, fixed it.
