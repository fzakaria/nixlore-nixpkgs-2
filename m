From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sqlalchemy: 1.4.20 -> 1.4.22
Date: Thu, 22 Jul 2021 13:26:50 +0000
Message-ID: <130237.c884910888@nixpkgs.nixlore.dev>
In-Reply-To: <130237@nixpkgs.nixlore.dev>
References: <130237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130237#issuecomment-884910888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
tests/unittest_brain.py:1289:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

node = <ClassDef.Derived3 l.3 at 0x7ffff1f957c0>

    def check_metaclass(node: nodes.ClassDef):
        meta = node.metaclass()
        assert isinstance(meta, nodes.ClassDef)
>       assert meta.name == "ABCMeta_typing"
E       AssertionError: assert 'Meta' == 'ABCMeta_typing'
E         - ABCMeta_typing
E         + Meta

tests/unittest_brain.py:1224: AssertionError
=========================== short test summary info ============================
FAILED tests/unittest_brain.py::TypingBrain::test_typing_alias_type - Asserti...
======= 1 failed, 912 passed, 36 skipped, 14 xfailed, 1 xpassed in 8.41s =======
error: build of '/nix/store/dn8w5p4i6jbaawywqc15vs862w6vc7xh-python3.9-astroid-2.5.1.drv' on 'ssh-ng://bill.r' failed: error: builder for '/nix/store/dn8w5p4i6jbaawywqc15vs862w6vc7xh-python3.9-astroid-2.5.1.drv' failed with exit code 1;
```
