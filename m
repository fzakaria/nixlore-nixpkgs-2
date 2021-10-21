From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-motd: init at 0.1.1
Date: Thu, 21 Oct 2021 21:11:23 +0000
Message-ID: <142516.r786204084@nixpkgs.nixlore.dev>
In-Reply-To: <142516@nixpkgs.nixlore.dev>
References: <142516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142516#pullrequestreview-786204084
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/142516#issuecomment-948987840)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-142516]$ sudo ./results/rust-motd/bin/rust-motd /home/test/default_config.toml > motd

...ew/pr-142516]$ cat motd 
up 2days 23h 48m 55s

Filesystems  Device                    Mount  Type  Used      Total   
  root       /dev/disk/by-label/nixos  /      ext4  472.1 GB  570.1 GB
  [==================================================================]

Last Login:

Last updated: 2021/10/21 11:04 pm
```

Looks good to me. 

I guess that it would have to placed in `environment.loginShellInit` to be useful on NIxOS.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
