From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioimaplib: support Python 3.10
Date: Mon, 13 Jun 2022 07:07:51 +0000
Message-ID: <177449.r1003870138@nixpkgs.nixlore.dev>
In-Reply-To: <177449@nixpkgs.nixlore.dev>
References: <177449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177449#pullrequestreview-1003870138
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
$ nix-review pr 177449
[...]
error: builder for '/nix/store/i3n828ka4rnvgf5ylfzz1jwnjpfd1hhh-python3.9-aioimaplib-0.9.0.drv' failed with exit code 1;
       last 10 log lines:
       >     self.assertEquals(('OK', [b'UNSUBSCRIBE completed.']),
       >
       > aioimaplib/tests/test_imapserver_imaplib.py::TestImapServerWithImaplib::test_subscribe_unsubscribe_lsub
       >   /build/source/aioimaplib/tests/test_imapserver_imaplib.py:344: DeprecationWarning: Please use assertEqual instead.
       >     self.assertEquals(('OK', [None]),
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED aioimaplib/tests/test_imapserver_imaplib2.py::TestImapServerIdle::test_idle
       > ================= 1 failed, 150 passed, 132 warnings in 8.12s ==================
```
