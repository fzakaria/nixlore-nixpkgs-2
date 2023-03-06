From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-bin: 0.14.2 -> 0.15.0
Date: Mon, 06 Mar 2023 17:48:44 +0000
Message-ID: <219744.c1456630850@nixpkgs.nixlore.dev>
In-Reply-To: <219744@nixpkgs.nixlore.dev>
References: <219744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219744#issuecomment-1456630850
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
running tests
ok      github.com/abiosoft/colima/cmd  0.265s
ok      github.com/abiosoft/colima/cmd/daemon   5.206s
--- FAIL: Test_extractZones (0.00s)
    --- FAIL: Test_extractZones/0 (0.00s)
        dnshosts_test.go:159: extractZones() = [{Name:ae. Records:[{Name:google IP:8.8.4.4 Regexp:<nil>}] DefaultIP:<nil>} {Name:localhost Records:[] DefaultIP:127.0.0.1} {Name:internal. Records:[{Name:host.docker IP:192.168.5.2 Regexp:<nil>} {Name:host.lima IP:192.168.5.2 Regexp:<nil>}] DefaultIP:<nil>} {Name:com. Records:[{Name:google IP:8.8.4.4 Regexp:<nil>} {Name:local.google IP:8.8.8.8 Regexp:<nil>}] DefaultIP:<nil>}], want [{Name:com. Records:[{Name:google IP:8.8.4.4 Regexp:<nil>} {Name:local.google IP:8.8.8.8 Regexp:<nil>} {Name:local.google IP:8.8.8.8 Regexp:<nil>}] DefaultIP:<nil>} {Name:ae. Records:[{Name:google IP:8.8.4.4 Regexp:<nil>}] DefaultIP:<nil>} {Name:localhost Records:[] DefaultIP:127.0.0.1} {Name:internal. Records:[{Name:host.lima IP:192.168.5.2 Regexp:<nil>} {Name:host.docker IP:192.168.5.2 Regexp:<nil>}] DefaultIP:<nil>}]
FAIL
FAIL    github.com/abiosoft/colima/daemon/process/gvproxy       0.170s
FAIL
```
