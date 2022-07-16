From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_inkscape:_1.2_=E2=86=92_1.2.1?=
Date: Sat, 16 Jul 2022 08:09:19 +0000
Message-ID: <181650.c1186115249@nixpkgs.nixlore.dev>
In-Reply-To: <181650@nixpkgs.nixlore.dev>
References: <181650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181650#issuecomment-1186115249
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
error: builder for '/nix/store/p4xpim8chsx1843m96p48szbnmpbm6l8-inkscape-1.2.1.tar.xz.drv' failed with exit code 1;
       last 10 log lines:
       > Warning: Problem : HTTP error. Will retry in 1 seconds. 3 retries left.
       >   0   510    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 503
       > Warning: Problem : HTTP error. Will retry in 2 seconds. 2 retries left.
       >   0   510    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 503
       > Warning: Problem : HTTP error. Will retry in 4 seconds. 1 retries left.
       >   0   510    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 503
       > error: cannot download inkscape-1.2.1.tar.xz from any mirror
       For full logs, run 'nix log /nix/store/p4xpim8chsx1843m96p48szbnmpbm6l8-inkscape-1.2.1.tar.xz.drv'.
  ```
and
```
 $ nix log /nix/store/p4xpim8chsx1843m96p48szbnmpbm6l8-inkscape-1.2.1.tar.xz.drv
trying https://media.inkscape.org/dl/resources/file/inkscape-1.2.1.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0   510    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 503
Warning: Problem : HTTP error. Will retry in 1 seconds. 3 retries left.
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0   510    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 503
Warning: Problem : HTTP error. Will retry in 2 seconds. 2 retries left.
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0   510    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 503
Warning: Problem : HTTP error. Will retry in 4 seconds. 1 retries left.
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0   510    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 503
error: cannot download inkscape-1.2.1.tar.xz from any mirror
```

Looks like `inkscape.org` is down, so maybe it's a temporary problem.
