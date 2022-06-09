From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olm: 3.2.11 -> 3.2.12
Date: Thu, 09 Jun 2022 00:10:25 +0000
Message-ID: <176943.c1150534314@nixpkgs.nixlore.dev>
In-Reply-To: <176943@nixpkgs.nixlore.dev>
References: <176943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176943#issuecomment-1150534314
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 176943` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- mirage-im
- mtxclient
- nheko
- weechatScripts.weechat-matrix-bridge

  1 package failed to build:

- opsdroid

  11 packages built:

- go-neb
- gomuks
- mautrix-whatsapp
- pantalaimon
- pantalaimon-headless
- purple-matrix
- python310Packages.matrix-nio
- python310Packages.python-olm
- python39Packages.matrix-nio
- python39Packages.python-olm
- weechatScripts.weechat-matrix
```
error: builder for '/nix/store/9k8fij6xd0xvmgxcm74y06q3jz2iffyd-python3.9-slackclient-2.9.3.drv' failed with exit code 1;
       last 10 log lines:
       >     File "/private/tmp/nix-build-python3.9-slackclient-2.9.3.drv-0/source/slack/web/base_client.py", line 202, in _request
       >       return await _request_with_session(
       >   RuntimeError: coroutine ignored GeneratorExit
       >
       >     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/webhook/test_webhook.py::TestWebhook::test_error_response - Conn...
       > ===== 1 failed, 250 passed, 1 skipped, 17 deselected, 2 warnings in 24.57s =====
       For full logs, run 'nix log /nix/store/9k8fij6xd0xvmgxcm74y06q3jz2iffyd-python3.9-slackclient-2.9.3.drv'.
error: 1 dependencies of derivation '/nix/store/diqsrmilhvvpx9pslxvxfyhlgsj9jf1d-python3.9-opsdroid-0.25.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k6mcgmxaxqnzdffnl8b5rqpx3fnklidy-review-shell.drv' failed to build
```
(may have been an existing issue though?)
