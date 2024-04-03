From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] capstone: 4.0.2 -> 5.0.1
Date: Wed, 03 Apr 2024 12:22:05 +0000
Message-ID: <245527.c2034436504@nixpkgs.nixlore.dev>
In-Reply-To: <245527@nixpkgs.nixlore.dev>
References: <245527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245527#issuecomment-2034436504
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arcz probably we need to pin only:
```
python312Packages.capstone_4  (work fine for py311)
python312Packages.cot (work fine for py311)
virtualbox
linuxPackages_latest.virtualbox
```
(👀 why capstone_4 failing)
