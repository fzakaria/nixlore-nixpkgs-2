From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Popups are broken in Jetbrains applications
Date: Fri, 17 Sep 2021 18:25:00 +0000
Message-ID: <138310.c921995564@nixpkgs.nixlore.dev>
In-Reply-To: <138310@nixpkgs.nixlore.dev>
References: <138310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138310#issuecomment-921995564
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither it helps to downgrade JDK to the version from 21.05:

```
  version = "11.0.10-b1427";
  src = fetchFromGitHub {
    owner = "JetBrains";
    repo = "JetBrainsRuntime";
    rev = "jb${version}";
    sha256 = "sha256-2cn+FiFfGpp7CBeQMAASVZwTm6DOFaXaWxAL/nVC2Nk=";
  };
```
