From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playwright.browsers: fix build
Date: Fri, 21 Oct 2022 18:24:42 +0000
Message-ID: <197095.c1287301140@nixpkgs.nixlore.dev>
In-Reply-To: <197095@nixpkgs.nixlore.dev>
References: <197095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197095#issuecomment-1287301140
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got:

```
error: undefined variable 'browsers'

       at /nix/store/jsib33haz5j61lr0z7sf9d0jzby8j36r-source/pkgs/development/python-modules/playwright/default.nix:214:14:

          213|
          214|     tests = {
             |              ^
          215|       inherit driver browsers;
(use '--show-trace' to show detailed location information)
```
