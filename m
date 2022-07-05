From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Tue, 05 Jul 2022 21:42:14 +0000
Message-ID: <177530.c1175527690@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#issuecomment-1175527690
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now `qmake2cmake-unstable` is failing during the test phase it seems. Here's the summary at the end of the failure:
```
       > =========================== short test summary info ============================
       > FAILED tests/test_conversion.py::test_subdirs - AssertionError: assert ['CMak...
       > FAILED tests/test_conversion.py::test_qml_modules - AssertionError: assert '\...
       > FAILED tests/test_conversion.py::test_install_targets - assert '\n# install_l...
       > ======================== 3 failed, 95 passed in 22.06s =========================
```
