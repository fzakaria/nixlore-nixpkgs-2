From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megapixels: 0.16.0 -> 1.0.1
Date: Sat, 08 May 2021 15:01:17 +0000
Message-ID: <121722.c835394472@nixpkgs.nixlore.dev>
In-Reply-To: <121722@nixpkgs.nixlore.dev>
References: <121722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121722#issuecomment-835394472
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `libGL` didn't fix it for me.

  Terminal output
![grafik](https://user-images.githubusercontent.com/23431373/117543263-4cdc2200-b01c-11eb-9917-975605c9ab9d.png)

GL-related stuff has known problems on non-NixOS (nixGL didn't help), this'd prolly need to be tested on an actual mobile NixOS system?

For completeness, here are some strace logs.

[megapixels.log](https://github.com/NixOS/nixpkgs/files/6446025/megapixels.log)
[megapixels_nixGL.log](https://github.com/NixOS/nixpkgs/files/6446026/megapixels_nixGL.log)
