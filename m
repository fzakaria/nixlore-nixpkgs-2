From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Sat, 14 May 2022 08:59:53 +0000
Message-ID: <169296.c1126674772@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1126674772
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
>     cp -r ${qtwebengine.dev}/libexec/* $out/bin
> ```

please try

```nix
# jami/client-qt.nix
{
  propagatedBuildInputs = [
    qtwebengine
    qtwebengine.dev
  ];
```
