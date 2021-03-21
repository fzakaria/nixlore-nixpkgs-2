From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qmk_firmware Broken in NixOS 20.09
Date: Sun, 21 Mar 2021 13:52:12 +0000
Message-ID: <117077.c803584098@nixpkgs.nixlore.dev>
In-Reply-To: <117077@nixpkgs.nixlore.dev>
References: <117077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117077#issuecomment-803584098
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actual build errors are:



```
make[1]: Leaving directory '/build/source'
Making pearl with keymap default                                                                       [ERRORS]
make[1]: Entering directory '/build/source'

 * The firmware is too large! 29122/28672 (450 bytes over)

make[1]: *** [tmk_core/rules.mk:379: check-size] Error 1
make[1]: Leaving directory '/build/source'
Making phantom with keymap default                                                                     [WARNINGS]
make[1]: Entering directory '/build/source'
make[1]: Leaving directory '/build/source'
Making planck/rev5 with keymap default                                                                 [ERRORS]
make[1]: Entering directory '/build/source'

 * The firmware is too large! 29284/28672 (612 bytes over)

make[1]: *** [tmk_core/rules.mk:379: check-size] Error 1
make[1]: Leaving directory '/build/source'
Making planck/light with keymap default                                                                [WARNINGS]
make[1]: Entering directory '/build/source'
make[1]: Leaving directory '/build/source'
Making planck/rev3 with keymap default                                                                 [WARNINGS]
make[1]: Entering directory '/build/source'
make[1]: Leaving directory '/build/source'
Making planck/rev4 with keymap default                                                                 [ERRORS]
make[1]: Entering directory '/build/source'

 * The firmware is too large! 29280/28672 (608 bytes over)

make[1]: *** [tmk_core/rules.mk:379: check-size] Error 1
make[1]: Leaving directory '/build/source'
Making planck/rev5 with keymap default                                                                 [ERRORS]
make[1]: Entering directory '/build/source'

 * The firmware is too large! 29284/28672 (612 bytes over)
...
Making preonic/rev2 with keymap default                                                                [ERRORS]
make[1]: Entering directory '/build/source'

 * The firmware is too large! 29732/28672 (1060 bytes over)

make[1]: *** [tmk_core/rules.mk:379: check-size] Error 1
make[1]: Leaving directory '/build/source'
Making preonic/rev1 with keymap default                                                                [ERRORS]
make[1]: Entering directory '/build/source'

 * The firmware is too large! 29732/28672 (1060 bytes over)

make[1]: *** [tmk_core/rules.mk:379: check-size] Error 1
make[1]: Leaving directory '/build/source'
Making preonic/rev2 with keymap default                                                                [ERRORS]
make[1]: Entering directory '/build/source'

 * The firmware is too large! 29732/28672 (1060 bytes over)
```
