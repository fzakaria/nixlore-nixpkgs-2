From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixVersions.stable: 2.8.0 -> 2.9.0
Date: Wed, 01 Jun 2022 14:50:42 +0000
Message-ID: <175541.c1143710657@nixpkgs.nixlore.dev>
In-Reply-To: <175541@nixpkgs.nixlore.dev>
References: <175541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175541#issuecomment-1143710657
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Result of `nixpkgs-review pr 175541` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> > 1 package marked as broken and skipped:
> > 50 packages failed to build:
> > 1 package built:
> 
> that's not useful as there's no logs and it builds on ofborg

@Artturin I got this before the result was posted:

```
error: build log of '/nix/store/1plc1skyvmzk1vdahim9gw3pqanpra6l-bundix-2.5.1.drv' is not available
error: build log of '/nix/store/56m7xadnvdwjys522zjwpq0lbnvav482-bundix-2.5.1' is not available
error: build log of '/nix/store/ayhs0a03iwvrrq6iri92da5ibgb6dics-cabal2nix-2.18.0.drv' is not available
error: build log of '/nix/store/d1lbq1rrc5kd8jg916wl4kv5dq2iylna-cabal2nix-2.18.0' is not available
error: build log of '/nix/store/6abw1qqmmf9z0hiszc6a7drlidqagz9w-colmena-0.3.0.drv' is not available
error: build log of '/nix/store/r5kzmgh7dnl0mks05r445lci5wl95h0q-colmena-0.3.0' is not available
error: build log of '/nix/store/g51dwwpcgy88kc6g27llq38ik4fdcr5s-comma-1.2.3.drv' is not available
error: build log of '/nix/store/xm8sp68ixkayj71pf5lj2wqhlkmzqc8l-comma-1.2.3' is not available
error: build log of '/nix/store/inqblhylmjbqhz87kbhvc3n78ipgax4v-common-updater-scripts.drv' is not available
error: build log of '/nix/store/6c3mdqgpsj3z4p1j59cj8mq9xkh58spz-common-updater-scripts' is not available
error: build log of '/nix/store/fhjv13h0dgpz3qa0zsscbk8wr5zrpa5j-crate2nix-0.10.0.drv' is not available
error: build log of '/nix/store/i9ardc9pfkbkyahygdxdnl1clknna5kd-crate2nix-0.10.0' is not available
error: build log of '/nix/store/5w0j7rjgf9n5s35zhajxgnrqgvhdbygr-dep2nix-unstable-2019-04-02.drv' is not available
error: build log of '/nix/store/cpzczzdfmvf0lw6avxx4hv8lm1yrzqka-dep2nix-unstable-2019-04-02' is not available
error: build log of '/nix/store/7fnpyxrbycx026lim136cbcfbr3il88z-dydisnix-unstable-2020-11-02.drv' is not available
error: build log of '/nix/store/q6bblssjn5dyxz492wmhkxwlkk7irnj1-dydisnix-unstable-2020-11-02' is not available
error: build log of '/nix/store/qy06lsjm82akl0vbgladhbcpd6l2vlhx-go2nix-1.3.0.drv' is not available
error: build log of '/nix/store/ilili2j56bvhwagmnm0wsvs28k6j44fp-go2nix-1.3.0' is not available
error: build log of '/nix/store/2k2k8cidm15snb211vy0k6hndqx5wlfd-libnixxml-unstable-2020-06-25.drv' is not available
error: build log of '/nix/store/r8anynpkj4q3wccg72qjc5fa4mpa309w-libnixxml-unstable-2020-06-25' is not available
error: build log of '/nix/store/j0sqyhlwljbr5lv86d2x573q84pqqz4b-quicklisp-to-nix-1.0.0.drv' is not available
error: build log of '/nix/store/8imhi2b7k6s9mpdnjh0qzmljhkxk3jq7-quicklisp-to-nix-1.0.0' is not available
error: build log of '/nix/store/5g9d26rnz0id9y6wjhsz6ckmjq2h8hdw-quicklisp-to-nix-system-info-1.0.0.drv' is not available
error: build log of '/nix/store/5ln7mbi2riqmgj1kgx7gc9j91afp8zzm-quicklisp-to-nix-system-info-1.0.0' is not available
```

no clue what happened here
