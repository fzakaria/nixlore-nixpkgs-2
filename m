From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-unwrapped: add nss to LD_LIBRARY_PATH
Date: Sat, 13 Aug 2022 21:53:06 +0000
Message-ID: <182069.c1214227536@nixpkgs.nixlore.dev>
In-Reply-To: <182069@nixpkgs.nixlore.dev>
References: <182069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182069#issuecomment-1214227536
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/dgzfhhwpsz3idz7j9pzp0qw05skxg7xr-discord-0.0.18/opt/Discord:/nix/store/p7paszzma218x9hpp8423k87dxj6f7nc-glib-2.72.3/lib:/nix/store/lvjcra8rxnss51bk5p67rd9x6pnlsi8r-libxshmfence-1.3/lib:/nix/store/6ddsjj2qjx4fri2akq5xnf25sxhip5p3-nss-3.68.4/lib:/nix/store/gzf7jnpc8c18jfzg4324wrshh1m4kb8v-nspr-4.34/lib:/nix/store/9ph75bbm1zhsz2pdf4k8jgj6wjjpnqlm-atk-2.38.0/lib:/nix/store/0ffdbny15hvzr5byh1fr5caaygim71l9-at-spi2-atk-2.38.0/lib:/nix/store/wcpl6nwja4s3lrcdz1r26vkbrga4p716-dbus-1.14.0-lib/lib:/nix/store/cq2fnzkg5lirbsbsmwnv324hcqw996jl-libdrm-2.4.112/lib:/nix/store/0aczmiyhwmnv5c705008czyb829aaicg-gdk-pixbuf-2.42.8/lib:/nix/store/jwg43f7874jk9a4p15cab6n4125rckhk-gtk+3-3.24.34/lib:/nix/store/d9s895jykbh2945xb6p620z22fkw1nil-pango-1.50.8/lib:/nix/store/wiz2aaxcnz7iv8p3hlhrlmdwymakj15w-cairo-1.16.0/lib:/nix/store/jzyxxfly9wgdrsmc9gcycqqllslhf014-libX11-1.7.2/lib:/nix/store/pidfd5l7z7z96mzzk64p8kd6bvkaz8js-libXcomposite-0.4.5/lib:/nix/store/47ywncbak6wcx3rsgcwdkhnhlmhy1cbh-libXdamage-1.1.5/lib:/nix/store/j14mh1x96wfhbfmp2lg3ysisw8qkn8ax-libXext-1.3.4/lib:/nix/store/dc1aizizzxh2f9aq2hd0fii623z7kc8h-libXfixes-6.0.0/lib:/nix/store/4j6q054h6wbf82d6pks5mbpd7mi23hz9-libXrandr-1.5.2/lib:/nix/store/x3alcyvp8aiglkhh8hry61hwba2mxgbz-expat-2.4.8/lib:/nix/store/wmhh93gh8hd42bdvd2f73nvrjwm8v5hv-libxcb-1.14/lib:/nix/store/gskc4c7hy3q4yvyyby6va8gdxjc2h628-libxkbcommon-1.4.1/lib:/nix/store/mf6r6ynz7xgwjyvj18yiasvsfja29diw-mesa-22.1.4/lib:/nix/store/j03jjz5wfw48mnwv592nc463ndlxa416-alsa-lib-1.2.7.1/lib:/nix/store/28qw3cyf7g1bac8kmgg4dz1hmsmr2qhm-at-spi2-core-2.44.1/lib:/nix/store/qps576jv35898jqj1lxgwi8dmcpdqh7n-cups-2.4.2-lib/lib]
```

nss is already in there.
