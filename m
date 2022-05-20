From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkgmap: 4897 -> 4899
Date: Fri, 20 May 2022 23:16:03 +0000
Message-ID: <168069.c1133456645@nixpkgs.nixlore.dev>
In-Reply-To: <168069@nixpkgs.nixlore.dev>
References: <168069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168069#issuecomment-1133456645
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/l78wkdjaanmyk1darwb1fsnbm3w88q9i-mkgmap-r4899-src.tar.gz.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://www.mkgmap.org.uk/download/mkgmap-r4899-src.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download mkgmap-r4899-src.tar.gz from any mirror
```
Upstream provides .tar.gz archive only for latest version (4902 currenty). So we should switch to `fetchsvn` for reproducable build.
