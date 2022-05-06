From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.limits: fix input tarball non-reproducibility
Date: Fri, 06 May 2022 16:34:39 +0000
Message-ID: <171832.c1119797140@nixpkgs.nixlore.dev>
In-Reply-To: <171832@nixpkgs.nixlore.dev>
References: <171832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171832#issuecomment-1119797140
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successful fetch on ofborg:

```
trying https://github.com/alisaifee/limits/archive/2.6.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   133  100   133    0     0    413      0 --:--:-- --:--:-- --:--:--   413
100 88449    0 88449    0     0  87918      0 --:--:--  0:00:01 --:--:-- 87918
```

Failed fetch on Hydra:

```
trying https://github.com/alisaifee/limits/archive/2.6.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 88440    0 88440    0     0   150k      0 --:--:-- --:--:-- --:--:--  150k
```

The archive size seems to have changed.
