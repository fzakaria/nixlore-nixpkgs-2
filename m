From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [WIP]: nixosTests.nixos-test-driver
Date: Sun, 09 Jan 2022 17:36:44 +0000
Message-ID: <154168.c1008341944@nixpkgs.nixlore.dev>
In-Reply-To: <154168@nixpkgs.nixlore.dev>
References: <154168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154168#issuecomment-1008341944
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current coverage status:

```
Name                               Stmts   Miss  Cover
------------------------------------------------------
test_driver/__init__.py               42      6    86%
test_driver/driver.py                 98     12    88%
test_driver/logger.py                 76      4    95%
test_driver/machine.py               519    132    75%
test_driver/polling_condition.py      52      0   100%
test_driver/vlan.py                   33      5    85%
------------------------------------------------------
TOTAL                                820    159    81%
```
