From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: apply security patches
Date: Tue, 10 Jan 2023 17:58:42 +0000
Message-ID: <208614.c1377643899@nixpkgs.nixlore.dev>
In-Reply-To: <208614@nixpkgs.nixlore.dev>
References: <208614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208614#issuecomment-1377643899
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/mpxfkmj5jdw4n3ny7zq4v58fxdc1rds0-CVE-2021-3695.CVE-2021-3696.CVE-2021-3697.CVE-2022-28733.CVE-2022-28734.CVE-2022-28735.CVE-2022-28736.CVE-2022-28737.29.patch.drv' failed with exit code 1;
       last 10 log lines:
       > Warning: Problem : HTTP error. Will retry in 1 seconds. 3 retries left.
       >   0   234    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 503
       > Warning: Problem : HTTP error. Will retry in 2 seconds. 2 retries left.
       >   0   234    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 503
       > Warning: Problem : HTTP error. Will retry in 4 seconds. 1 retries left.
       >   0   234    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 503
       > error: cannot download CVE-2021-3695.CVE-2021-3696.CVE-2021-3697.CVE-2022-28733.CVE-2022-28734.CVE-2022-28735.CVE-2022-28736.CVE-2022-28737.29.patch from any mirror
       For full logs, run 'nix log /nix/store/mpxfkmj5jdw4n3ny7zq4v58fxdc1rds0-CVE-2021-3695.CVE-2021-3696.CVE-2021-3697.CVE-2022-28733.CVE-2022-28734.CVE-2022-28735.CVE-2022-28736.CVE-2022-28737.29.patch.drv'.
```

weird x86_64-linux ofborg is failing with lots of these
