From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yersinia: add -fcommon workaround
Date: Mon, 06 Jun 2022 07:10:56 +0000
Message-ID: <176461.c1147123247@nixpkgs.nixlore.dev>
In-Reply-To: <176461@nixpkgs.nixlore.dev>
References: <176461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176461#issuecomment-1147123247
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with a somewhat obscure error:

```
UNAME_MACHINE = aarch64
UNAME_RELEASE = 5.15.43
UNAME_SYSTEM  = Linux
UNAME_VERSION = #1-NixOS SMP Wed May 25 12:42:07 UTC 2022
configure: error: cannot guess build type; you must specify one
```

I'll have a look. Checking if it's a flake meanwhile:

@ofborg build yersinia
