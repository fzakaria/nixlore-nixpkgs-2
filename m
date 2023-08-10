From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitm6: init at 0.3.0
Date: Thu, 10 Aug 2023 10:57:16 +0000
Message-ID: <246382.r1571621005@nixpkgs.nixlore.dev>
In-Reply-To: <246382@nixpkgs.nixlore.dev>
References: <246382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246382#pullrequestreview-1571621005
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/246382#issuecomment-1672990654)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-246382-1]$ sudo ./results/mitm6/bin/mitm6 
Starting mitm6 using the following configuration:
Primary adapter: wlp3s0 [3d:11:71:21:70:f4]
IPv4 address: 192.168.111.115
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
