From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 16.1.3 -> 16.3.0
Date: Wed, 26 Jul 2023 14:57:12 +0000
Message-ID: <245517.r1547551751@nixpkgs.nixlore.dev>
In-Reply-To: <245517@nixpkgs.nixlore.dev>
References: <245517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245517#pullrequestreview-1547551751
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to a release-23.05 branch and deployed for manual testing. Turns out, the `gitlab-db-config.service` keeps failing on my end and it has been [reported to gitlab already](https://gitlab.com/gitlab-org/gitlab/-/issues/419593).

Also worth noting:
```
Jul 26 16:02:43 services y62wgksq521yrmnkg8i48zdvxhpflsm5-gitlab-db-config[231061]: WARNING: The Rust extension for prometheus-client-mmap is unavailable, falling back to the legacy C extension.
Jul 26 16:02:43 services y62wgksq521yrmnkg8i48zdvxhpflsm5-gitlab-db-config[231061]:   The Rust extension will be required in the next version. If you are compiling this gem from source,
Jul 26 16:02:43 services y62wgksq521yrmnkg8i48zdvxhpflsm5-gitlab-db-config[231061]:   ensure your build system has a Rust compiler and clang: https://gitlab.com/gitlab-org/ruby/gems/prometheus-client-mmap
```
