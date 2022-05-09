From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentry-sdk: fix build, python3Packages.weasyprint:
Date: Mon, 09 May 2022 18:25:49 +0000
Message-ID: <172180.c1121433134@nixpkgs.nixlore.dev>
In-Reply-To: <172180@nixpkgs.nixlore.dev>
References: <172180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172180#issuecomment-1121433134
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like a dependency is broken... 

```
error: builder for '/nix/store/5na9pvl48ysqh3kcfcdsszv83w8vap9i-python3.10-pydyf-0.1.2.drv' failed with exit code 1;
       last 10 log lines:
       > >                   assert 0, (
       >                         f'Pixel ({x}, {y}) in {name}: '
       >                         f'reference rgba{reference}, got rgba{value}')
       > E                   AssertionError: Pixel (0, 5) in test_text: reference rgba(255, 255, 255), got rgba(223, 223, 223)
       >
       > tests/__init__.py:69: AssertionError
```
