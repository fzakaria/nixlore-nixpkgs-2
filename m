From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 2021.5.3 -> 2021.5.4
Date: Sat, 15 May 2021 22:10:22 +0000
Message-ID: <123056.c841732404@nixpkgs.nixlore.dev>
In-Reply-To: <123056@nixpkgs.nixlore.dev>
References: <123056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123056#issuecomment-841732404
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same for me with aarch64-linux (Raspberry Pi 4). I guess that I would see the same output if I could scroll back more...

```bash
[...]
=========================== short test summary info ============================
FAILED tests/components/mobile_app/test_webhook.py::test_webhook_handle_get_config[pyloop]
===== 1 failed, 8959 passed, 5 skipped, 465 warnings in 5707.48s (1:35:07) =====
builder for '/nix/store/g2vmjkhjsrzj0dzp2586vldfhdvgidwy-homeassistant-2021.5.4.drv' failed with exit code 1
error: build of '/nix/store/g2vmjkhjsrzj0dzp2586vldfhdvgidwy-homeassistant-2021.5.4.drv' failed
```
