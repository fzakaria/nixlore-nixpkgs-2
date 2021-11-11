From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcre2: ftp.pcre.org looks defunct
Date: Thu, 11 Nov 2021 21:20:40 +0000
Message-ID: <145546.c966633697@nixpkgs.nixlore.dev>
In-Reply-To: <145546@nixpkgs.nixlore.dev>
References: <145546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145546#issuecomment-966633697
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hash is still ok?

```
$ nix-build . -A pcre2.src --check
checking outputs of '/nix/store/12lw9q06n2j6h5x8hsamdsh3yjk2i6g9-pcre2-10.37.tar.bz2.drv'...

trying https://github.com/PhilipHazel/pcre2/releases/download/pcre2-10.37/pcre2-10.37.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   658  100   658    0     0   2043      0 --:--:-- --:--:-- --:--:--  2043
100 1688k  100 1688k    0     0   779k      0  0:00:02  0:00:02 --:--:-- 1745k
/nix/store/an15rwsimzw7ncwkxxn22ahkjh73npjk-pcre2-10.37.tar.bz2
```
as far as I can tell, yes.
