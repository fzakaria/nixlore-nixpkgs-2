From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.36.1 -> 1.37.1
Date: Sun, 04 Dec 2022 20:29:10 +0000
Message-ID: <204458.r1203703816@nixpkgs.nixlore.dev>
In-Reply-To: <204458@nixpkgs.nixlore.dev>
References: <204458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204458#pullrequestreview-1203703816
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with nix-review and the binary exits right after start
```
2022-12-04 21:25:27: netdata INFO  : MAIN : CONFIG: cannot load user config '/etc/netdata/netdata.conf'. Will try the stock version.
2022-12-04 21:25:27: netdata INFO  : MAIN : CONFIG: cannot load stock config '/nix/store/1qrbwygfkrgvyd8fyfsrdl8yw3ljvyrc-netdata-1.37.0/lib/netdata/conf.d/netdata.conf'. Running with internal defaults.
2022-12-04 21:25:27: netdata INFO  : MAIN : CONFIG: cannot load cloud config '/var/lib/netdata/cloud.d/cloud.conf'. Running with internal defaults.
2022-12-04 21:25:27: netdata ERROR : MAIN : uv_fs_scandir(/var/cache/netdata): no such file or directory (errno 2, No such file or directory)
2022-12-04 21:25:27: netdata FATAL : netdata : Cannot change directory to '/etc/netdata' # : No such file or directory

netdata[0x45d9cf]
netdata[0x43672e]
netdata[0x438544]
netdata[0x42bed2]
/nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libc.so.6(+0x2924e)[0x7f831462924e]
/nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libc.so.6(__libc_start_main+0x89)[0x7f8314629309]
netdata[0x42e435]
2022-12-04 21:25:27: netdata INFO  : MAIN : EXIT: netdata prepares to exit with code 1...
2022-12-04 21:25:27: netdata INFO  : MAIN : EXIT: cleaning up the database...
2022-12-04 21:25:27: netdata INFO  : MAIN : Cleaning up database [0 hosts(s)]...
2022-12-04 21:25:27: netdata INFO  : MAIN : EXIT: all done - netdata is now exiting - bye bye...
```
