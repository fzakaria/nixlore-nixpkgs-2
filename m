From: "Panadestein" <Panadestein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: 5.14.10.3738 -> 5.15.0.4063
Date: Wed, 28 Jun 2023 12:50:06 +0000
Message-ID: <238854.c1611341733@nixpkgs.nixlore.dev>
In-Reply-To: <238854@nixpkgs.nixlore.dev>
References: <238854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238854#issuecomment-1611341733
X-GitHub-Login: Panadestein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is broken now. The URL is incorrect:

```bash
building the system configuration...
error: builder for '/nix/store/iw382l1yiv7v4maw7kd66cs3ysgrnh80-zoom_x86_64.pkg.tar.xz.drv' failed with exit code 1;
       last 8 log lines:
       >
       > trying https://zoom.us/client/5.15.0.4063/zoom_x86_64.pkg.tar.xz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 403
       > error: cannot download zoom_x86_64.pkg.tar.xz from any mirror
       For full logs, run 'nix log /nix/store/iw382l1yiv7v4maw7kd66cs3ysgrnh80-zoom_x86_64.pkg.tar.xz.drv'.
```
