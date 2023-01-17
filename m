From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra_unstable: 2022-12-05 -> 2022-12-23
Date: Tue, 17 Jan 2023 14:49:41 +0000
Message-ID: <207649.c1385543340@nixpkgs.nixlore.dev>
In-Reply-To: <207649@nixpkgs.nixlore.dev>
References: <207649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207649#issuecomment-1385543340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this update two test are failing:
```
The following jobs failed:
+--------------------------------------+------------------------------+
| Job ID                               | Test File                    |
+--------------------------------------+------------------------------+
| 694E34DE-84E4-11ED-8232-DC0CE1DAF86B | Hydra/Controller/User/ldap.t |
+--------------------------------------+------------------------------+
                                  Yath Result Summary
----------------------------------------------------------------------------------------
     Fail Count: 1
     File Count: 90
Assertion Count: 1371
      Wall Time: 45.97 seconds
       CPU Time: 510.74 seconds (usr: 0.73s | sys: 0.08s | cusr: 427.82s | csys: 82.11s)
      CPU Usage: 1110%
    -->  Result: FAILED  <--
1..1
not ok 1 - Passed tests when run by yath
yath exited with 256FAIL: test.pl
===================
1 of 2 tests failed
===================
```
