From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facter: 3.14.15 -> 3.14.16
Date: Fri, 12 Feb 2021 08:55:16 +0000
Message-ID: <112872.r589268667@nixpkgs.nixlore.dev>
In-Reply-To: <112872@nixpkgs.nixlore.dev>
References: <112872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112872#pullrequestreview-589268667
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112872#issuecomment-778064116)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-112872]$ ./results/facter/bin/facter -v
3.14.16
...ew/pr-112872]$ ./results/facter/bin/facter networking.ip
2021-02-12 09:53:24.540949 WARN  leatherman.ruby:493 - preferred ruby library "/nix/store/9j97qbvrrpm7d3s1vzb93c7s119hwbgq-ruby-2.6.6/lib/libruby.so" could not be loaded.
2021-02-12 09:53:24.541185 WARN  puppetlabs.facter - could not locate a ruby library: facts requiring Ruby will not be resolved.
192.168.112.175
```

Besides the warning, seems to work.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
