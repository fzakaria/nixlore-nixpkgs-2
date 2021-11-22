From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.installer: increase the VM memory
Date: Mon, 22 Nov 2021 15:38:19 +0000
Message-ID: <146810.c975651439@nixpkgs.nixlore.dev>
In-Reply-To: <146810@nixpkgs.nixlore.dev>
References: <146810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146810#issuecomment-975651439
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even on current master it gets fixed for me if I decrease the size again:
```
virtualisation.memorySize = 1536;
```
(Though we'd probably need to add some parametrization for `makeInstallerTest` to only apply it selectively.)
