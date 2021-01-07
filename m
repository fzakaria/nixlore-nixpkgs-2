From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2020.12.2 -> 2021.1.0 (+entourage)
Date: Thu, 07 Jan 2021 06:54:25 +0000
Message-ID: <108602.c755925328@nixpkgs.nixlore.dev>
In-Reply-To: <108602@nixpkgs.nixlore.dev>
References: <108602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108602#issuecomment-755925328
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builder for '/nix/store/ydn05m1q9i58jgzk950fk6m3z5fhpkv7-homeassistant-2021.1.0.drv' failed with exit code 1; last 10 log lines:
  tests/components/frontend/test_init.py::test_auth_authorize[pyloop]
  tests/components/frontend/test_init.py::test_static_paths[pyloop]
    /build/source/homeassistant/components/http/ban.py:48: DeprecationWarning: Changing state of started or joined application is deprecated
      app[KEY_BANNED_IPS] = await async_load_ip_bans_config(
  
  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  FAILED tests/util/yaml/test_init.py::TestSecrets::test_secrets_credstash - ke...
  FAILED tests/util/yaml/test_init.py::TestSecrets::test_secrets_from_unrelated_fails
  ====== 2 failed, 2481 passed, 1 skipped, 10 warnings in 72.51s (0:01:12) =======
