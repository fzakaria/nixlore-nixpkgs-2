From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gtk4:_4.8.2_=E2=86=92_4.8.3?=
Date: Sat, 24 Dec 2022 14:40:23 +0000
Message-ID: <207322.c1364539594@nixpkgs.nixlore.dev>
In-Reply-To: <207322@nixpkgs.nixlore.dev>
References: <207322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207322#issuecomment-1364539594
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims `gtksourceview5` started failing it's tests as https://hydra.nixos.org/log/5ayrdz8hlng38kfrqx7xpjy4q6lkmm74-gtksourceview-5.6.1.drv after 0b714816fdc46eb9621d632ea573b841ee4d0ec8 `gtk4: 4.8.2 → 4.8.3`:

```
Summary of Failures:

16/26 test-buffer               FAIL            0.12s   killed by signal 5 SIGTRAP
19/26 test-printcompositor      FAIL            0.08s   killed by signal 5 SIGTRAP
20/26 test-space-drawer         FAIL            0.07s   killed by signal 5 SIGTRAP
21/26 test-view                 FAIL            0.07s   killed by signal 5 SIGTRAP
22/26 test-vim-input            FAIL            0.07s   killed by signal 5 SIGTRAP
25/26 test-vim-state            FAIL            0.13s   killed by signal 5 SIGTRAP
```
