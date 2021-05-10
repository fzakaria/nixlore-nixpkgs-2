From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bochs: Fix compilation [ZHF]
Date: Mon, 10 May 2021 18:00:53 +0000
Message-ID: <122453.c837058198@nixpkgs.nixlore.dev>
In-Reply-To: <122453@nixpkgs.nixlore.dev>
References: <122453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122453#issuecomment-837058198
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still fails?

```
❯ nix-build -A bochs
ranlib libcpu.a
make[1]: Leaving directory '/build/bochs-2.6.11/cpu'
echo done
done
error: builder for '/nix/store/97fx3m3jn3fd1kmr0jych86izlzk75xi-bochs-2.6.11.drv' failed with exit code 2;
       last 10 log lines:
       > a - mult64.o
       > a - shift64.o
       > a - bit64.o
       > a - stack64.o
       > a - bmi64.o
       > a - vapic.o
       > ranlib libcpu.a
       > make[1]: Leaving directory '/build/bochs-2.6.11/cpu'
       > echo done
       > done
       For full logs, run 'nix log /nix/store/97fx3m3jn3fd1kmr0jych86izlzk75xi-bochs-2.6.11.drv'.
```
