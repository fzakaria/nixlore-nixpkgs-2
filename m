From: "kangaroo" <kangaroo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: isl_0_20
Date: Thu, 20 Apr 2023 22:50:26 +0000
Message-ID: <226578.c1517033158@nixpkgs.nixlore.dev>
In-Reply-To: <226578@nixpkgs.nixlore.dev>
References: <226578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226578#issuecomment-1517033158
X-GitHub-Login: kangaroo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leifhelm It looks like you didn't provision enough ram: 

```
***MEMORY-ERROR***: qemu-riscv64[332896]: GSlice: failed to allocate 496 bytes (alignment: 512): Cannot allocate memory
```
