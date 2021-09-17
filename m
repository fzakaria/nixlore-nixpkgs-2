From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Popups are broken in Jetbrains applications
Date: Fri, 17 Sep 2021 18:12:03 +0000
Message-ID: <138310.c921987987@nixpkgs.nixlore.dev>
In-Reply-To: <138310@nixpkgs.nixlore.dev>
References: <138310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138310#issuecomment-921987987
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't help either:

```
  version = "11_0_12-b1504.27";
  src = fetchFromGitHub {
    owner = "JetBrains";
    repo = "JetBrainsRuntime";
    rev = "jb${version}";
    sha256 = "+0AYGMoXQux+vqD/hZ9SDargOK2yM99G4YAdupQGBT8=";
  };
```
