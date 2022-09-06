From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix pkgs static libuv compilation error
Date: Tue, 06 Sep 2022 07:06:14 +0000
Message-ID: <189650.c1237741684@nixpkgs.nixlore.dev>
In-Reply-To: <189650@nixpkgs.nixlore.dev>
References: <189650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189650#issuecomment-1237741684
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems we get eval failure:

```
trying https://patch-diff.githubusercontent.com/raw/libuv/libuv/pull/3735.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1575    0  1575    0     0  15658      0 --:--:-- --:--:-- --:--:-- 15750
error: hash mismatch in fixed-output derivation '/nix/store/y7c544jsjj56zb7s1skiq9x11md84jyr-3735.patch.drv':
         specified: sha256-VLE9JKIgzecacplLMTwlk2O8KCnVMXEAm+mZzXU5rG8=
            got:    sha256-6XsjrseD8a+ny887EKOX0NmHocLMXGf2YL13vkNHUZ0=
```
