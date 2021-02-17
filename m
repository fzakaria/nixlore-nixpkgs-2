From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: enable tests and fix version output
Date: Wed, 17 Feb 2021 07:44:13 +0000
Message-ID: <113304.c780370306@nixpkgs.nixlore.dev>
In-Reply-To: <113304@nixpkgs.nixlore.dev>
References: <113304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113304#issuecomment-780370306
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There ware a issue with the tests on Darwin. 

Tests are still broken on darwin:
```
# github.com/dundee/gdu/cmd [github.com/dundee/gdu/cmd.test]
cmd/run_test.go:101:12: undefined: device.LinuxDevicesInfoGetter
cmd/run_test.go:136:12: undefined: device.LinuxDevicesInfoGetter
FAIL    github.com/dundee/gdu/cmd [build failed]
```
