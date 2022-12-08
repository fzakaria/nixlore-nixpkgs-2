From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] pgadmin4: apply patch for CVE-2022-4223
Date: Thu, 08 Dec 2022 22:53:55 +0000
Message-ID: <204326.c1343476163@nixpkgs.nixlore.dev>
In-Reply-To: <204326@nixpkgs.nixlore.dev>
References: <204326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204326#issuecomment-1343476163
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems there is a test that does not behave correctly under load

```
       > Test "run browser test" failed with error: "command `cd /pgadmin/pgadmin4-6.8/web          && python regression/runtests.py --pkg browser --exclude          browser.tests.test_ldap_login.LDAPLoginTestCase,browser.tests.test_ldap_login` failed (exit code 1)"
```

Not able to reproduce locally and it works fine on aarch64-linux and x86_64-darwin.
