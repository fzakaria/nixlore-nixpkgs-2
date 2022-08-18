From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xmind does not compile in master
Date: Thu, 18 Aug 2022 16:57:25 +0000
Message-ID: <187312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187312
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `xmind` in a current git checkout of the Nixpkgs repo gives the following error:

~~~
error: builder for '/nix/store/z055lhw94m1m7fphk880kz8lda96sj5m-xmind.png?h=xmind.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://aur.archlinux.org/cgit/aur.git/plain/xmind.png?h=xmind
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download xmind.png?h=xmind from any mirror
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187312
