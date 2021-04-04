From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openhomedevice: init at 1.0.0
Date: Sun, 04 Apr 2021 10:44:14 +0000
Message-ID: <118453.c813011409@nixpkgs.nixlore.dev>
In-Reply-To: <118453@nixpkgs.nixlore.dev>
References: <118453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118453#issuecomment-813011409
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/46wxdrylxzn8dfb2kxhyrl8ja2mb07ls-homeassistant-2021.3.4.drv' failed with exit code 5; last 10 log lines:
  ../../nix/store/pcsjm5rkczklba3j2jm0444ydlgvd2k9-python3.8-python-jose-3.2.0/lib/python3.8/site-packages/jose/backends/cryptography_backend.py:18
  ../../nix/store/pcsjm5rkczklba3j2jm0444ydlgvd2k9-python3.8-python-jose-3.2.0/lib/python3.8/site-packages/jose/backends/cryptography_backend.py:18
  ../../nix/store/pcsjm5rkczklba3j2jm0444ydlgvd2k9-python3.8-python-jose-3.2.0/lib/python3.8/site-packages/jose/backends/cryptography_backend.py:18
  ../../nix/store/pcsjm5rkczklba3j2jm0444ydlgvd2k9-python3.8-python-jose-3.2.0/lib/python3.8/site-packages/jose/backends/cryptography_backend.py:18
  ../../nix/store/pcsjm5rkczklba3j2jm0444ydlgvd2k9-python3.8-python-jose-3.2.0/lib/python3.8/site-packages/jose/backends/cryptography_backend.py:18
    /nix/store/pcsjm5rkczklba3j2jm0444ydlgvd2k9-python3.8-python-jose-3.2.0/lib/python3.8/site-packages/jose/backends/cryptography_backend.py:18: CryptographyDeprecationWarning: int_from_bytes is deprecated, use int.from_bytes instead
      from cryptography.utils import int_from_bytes, int_to_bytes
  
  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  ============================= 5 warnings in 6.20s ==============================
cannot build derivation '/nix/store/5r49dy9npkf7z23rwh68jhzfx0p7b0fd-env.drv': 1 dependencies couldn't be built
```
