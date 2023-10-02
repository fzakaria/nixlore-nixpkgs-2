From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiftool: 12.65 -> 12.68
Date: Mon, 02 Oct 2023 05:08:57 +0000
Message-ID: <258383.r1652113936@nixpkgs.nixlore.dev>
In-Reply-To: <258383@nixpkgs.nixlore.dev>
References: <258383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258383#pullrequestreview-1652113936
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not done building this but I've had one error so far:

```
error: builder for '/nix/store/hzwrb6vjyw2y8p64dpfk0b6rqq570rdn-paperless-ngx-1.17.2.drv' failed with exit code 1;
       last 10 log lines:
       >
       > paperless/tests/test_settings.py::TestDBSettings::test_db_timeout_with_not_sqlite
       >   /build/source/src/paperless/tests/test_settings.py:340: DeprecationWarning: assertDictContainsSubset is deprecated
       >     self.assertDictContainsSubset(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED src/paperless_mail/tests/test_mail.py::TestMail::test_handle_mail_account_delete - AssertionError: 0 != 1
       > 1 failed, 771 passed, 13 skipped, 52 warnings in 350.12s (0:05:50)
       > /nix/store/3pfjacvdg9f491lfqc9qb2d0nknx73fb-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
```
