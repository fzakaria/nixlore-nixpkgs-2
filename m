From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Tue, 12 Oct 2021 23:54:52 +0000
Message-ID: <126411.c941751914@nixpkgs.nixlore.dev>
In-Reply-To: <126411@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#issuecomment-941751914
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

weird, it looks like sphinx still failed?

https://hydra.nixos.org/build/155876400

```
trying https://github.com/sphinx-doc/sphinx/archive/v4.0.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   125  100   125    0     0    838      0 --:--:-- --:--:-- --:--:--   844
100 6008k    0 6008k    0     0  6351k      0 --:--:-- --:--:-- --:--:-- 6351k
unpacking source archive /build/v4.0.2.tar.gz
mv: cannot stat 'tests/roots/test-images/testima'$'\314\210''ge.png': No such file or directory
builder for '/nix/store/ikcqw7ky50c1hcqb8pnkr8bmh3b9w2g8-source.drv' failed with exit code 1
```
