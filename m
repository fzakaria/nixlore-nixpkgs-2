From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html2text: 1.3.2a -> 2.0.0
Date: Sat, 06 Feb 2021 14:12:03 +0000
Message-ID: <112094.c774483559@nixpkgs.nixlore.dev>
In-Reply-To: <112094@nixpkgs.nixlore.dev>
References: <112094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112094#issuecomment-774483559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails on darwin:

```
builder for '/nix/store/844ar9pw665hxvsrlyswr8dl5l39kaav-html2text-2.0.0.drv' failed with exit code 1; last 9 log lines:
  unpacking sources
  unpacking source archive /nix/store/gah5gc2bdx8qjl8prpxar2ld0fhk8mdq-source
  source root is source
  patching sources
  configuring
  configure flags: --prefix=/nix/store/9adj6vf0i60365cqbqk8gag43fwkl770-html2text-2.0.0
  Checking C++ compiler... use "clang++"
  Checking for socket libraries... no extra libraries required
  Checking for iconv libraries... Error: Could not determine the library for the iconv API.
```
