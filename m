From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.14.0 -> 1.16.0
Date: Fri, 10 Jun 2022 07:32:08 +0000
Message-ID: <177102.c1152061943@nixpkgs.nixlore.dev>
In-Reply-To: <177102@nixpkgs.nixlore.dev>
References: <177102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177102#issuecomment-1152061943
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nom-build -A unbound
these 2 derivations will be built:
  /nix/store/004qbsxliysxg1lf58n9m9hw6072mq6g-unbound-1.16.0.tar.gz.drv
  /nix/store/3ahp5ych37z97idm5ikfhx84znk83529-unbound-1.16.0.drv
unbound-1.16.0.tar.gz> building '/nix/store/004qbsxliysxg1lf58n9m9hw6072mq6g-unbound-1.16.0.tar.gz.drv'
unbound-1.16.0.tar.gz> 
unbound-1.16.0.tar.gz> trying https://nlnetlabs.nl/downloads/unbound/unbound-1.16.0.tar.gz
unbound-1.16.0.tar.gz>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
unbound-1.16.0.tar.gz>                                  Dload  Upload   Total   Spent    Left  Speed
unbound-1.16.0.tar.gz>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
unbound-1.16.0.tar.gz> curl: (7) Failed to connect to nlnetlabs.nl port 443 after 249 ms: Connection refused
unbound-1.16.0.tar.gz> error: cannot download unbound-1.16.0.tar.gz from any mirror
```

Temporary bloop.
