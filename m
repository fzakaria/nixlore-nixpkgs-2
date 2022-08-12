From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: publicsuffix-list /build/file: No such file or directory
Date: Fri, 12 Aug 2022 14:43:53 +0000
Message-ID: <178825.c1213193461@nixpkgs.nixlore.dev>
In-Reply-To: <178825@nixpkgs.nixlore.dev>
References: <178825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178825#issuecomment-1213193461
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can confirm:

```
$ nix build --rebuild -L nixpkgs-unstable#publicsuffix-list
publicsuffix-list> trying https://github.com/publicsuffix/list/archive/2533d032871e1ef1f410fc0754b848d4587c8021.tar.gz
publicsuffix-list>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
publicsuffix-list>                                  Dload  Upload   Total   Spent    Left  Speed
publicsuffix-list>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
publicsuffix-list> 100  104k    0  104k    0     0   149k      0 --:--:-- --:--:-- --:--:--  753k
publicsuffix-list> unpacking source archive /build/2533d032871e1ef1f410fc0754b848d4587c8021.tar.gz
publicsuffix-list> tar: /build/file: Cannot open: No such file or directory
publicsuffix-list> tar: Error is not recoverable: exiting now
error: builder for '/nix/store/8a4s36ji5kpybvh01b733w42zhk0nid9-publicsuffix-list-2021-09-03.drv' failed with exit code 2;
       last 9 log lines:
       >
       > trying https://github.com/publicsuffix/list/archive/2533d032871e1ef1f410fc0754b848d4587c8021.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > 100  104k    0  104k    0     0   149k      0 --:--:-- --:--:-- --:--:--  753k
       > unpacking source archive /build/2533d032871e1ef1f410fc0754b848d4587c8021.tar.gz
       > tar: /build/file: Cannot open: No such file or directory
       > tar: Error is not recoverable: exiting now
       For full logs, run 'nix log /nix/store/8a4s36ji5kpybvh01b733w42zhk0nid9-publicsuffix-list-2021-09-03.drv'.
```
