From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Tue, 29 Nov 2022 18:14:50 +0000
Message-ID: <202526.c1331096066@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1331096066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
gcc -march=x86-64-v2 -Q --help=target | rg -e march -e mtune
  -march=                               x86-64-v2
  -mtune-ctrl=
  -mtune=                               generic
  Known valid arguments for -march= option:
  Known valid arguments for -mtune= option:
```
