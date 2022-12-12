From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vitess: init at 15.0.0
Date: Mon, 12 Dec 2022 13:18:56 +0000
Message-ID: <203905.c1346485327@nixpkgs.nixlore.dev>
In-Reply-To: <203905@nixpkgs.nixlore.dev>
References: <203905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203905#issuecomment-1346485327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `vitess.passthru.tests` are failing on all platforms.

```
    vttestserver_test.go:64: 
                Error Trace:    vttestserver_test.go:64
                Error:          Received unexpected error:
                                fork/exec bin/mysqlctl: no such file or directory
                Test:           TestRunsVschemaMigrations
```
