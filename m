From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: 5.1.0 -> 5.1.1
Date: Tue, 22 Jun 2021 21:13:10 +0000
Message-ID: <127810.r690001199@nixpkgs.nixlore.dev>
In-Reply-To: <127810@nixpkgs.nixlore.dev>
References: <127810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127810#pullrequestreview-690001199
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tests still fail on darwin:
```
# github.com/dundee/gdu/v5/cmd/gdu/app [github.com/dundee/gdu/v5/cmd/gdu/app.test]
cmd/gdu/app/app_test.go:152:3: undefined: device.LinuxDevicesInfoGetter
cmd/gdu/app/app_test.go:182:3: undefined: device.LinuxDevicesInfoGetter
FAIL    github.com/dundee/gdu/v5/cmd/gdu/app [build failed]
FAIL
```
