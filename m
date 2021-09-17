From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Popups are broken in Jetbrains applications
Date: Fri, 17 Sep 2021 18:07:15 +0000
Message-ID: <138310.c921985073@nixpkgs.nixlore.dev>
In-Reply-To: <138310@nixpkgs.nixlore.dev>
References: <138310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138310#issuecomment-921985073
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does NOT help:

```
  version = "11_0_12-b1504.28";
  src = fetchFromGitHub {
    owner = "JetBrains";
    repo = "JetBrainsRuntime";
    rev = "jb${version}";
    sha256 = "ZscfPzhbjCY/veXP4e7ICd043Lsqs3FSdvFHWXSJgg8=";
  };
```
