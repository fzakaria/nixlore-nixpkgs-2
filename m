From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python311Packages.poetry has doctest failures
Date: Fri, 25 Nov 2022 19:39:04 +0000
Message-ID: <202732.c1327835095@nixpkgs.nixlore.dev>
In-Reply-To: <202732@nixpkgs.nixlore.dev>
References: <202732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202732#issuecomment-1327835095
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found that I can work around this issue by replacing:
```
        pkgs.python311Packages.poetry
```
with
```
    pkgs.python311
    pkgs.poetry
```
