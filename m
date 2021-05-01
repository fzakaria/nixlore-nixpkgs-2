From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: 8.0 -> 9.1
Date: Sat, 01 May 2021 16:44:14 +0000
Message-ID: <120549.c830659858@nixpkgs.nixlore.dev>
In-Reply-To: <120549@nixpkgs.nixlore.dev>
References: <120549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120549#issuecomment-830659858
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything in unixtools builds:

```
$ nix-build -A netbsd.column -A netbsd.getconf -A netbsd.getent -A netbsd.locale
/nix/store/ihdyybd3hjsra8bx5xfvkb0l6y47qans-column-netbsd-9.1
/nix/store/8vp89svqlgjfp90s20jqs4y8byb43cd3-getconf-netbsd-9.1
/nix/store/d12wfd7p3qj2wzycdm0p6vbzr0c84g9c-getent-netbsd-9.1
/nix/store/1rb4nahid5lp167z1s026v4dsjsxcyd7-locale-netbsd-9.1
```

* `samba4` is marked as broken (on darwin at least).
* A dependency of `swtpm` is not supported on darwin
* bash-my-aws works: `/nix/store/54k7anpjf50nz8zk6hmn7smv5gbjf4iw-bash-my-aws-20200111`
* microscheme works: `/nix/store/64pc2yg12mbgzlrnhhgjbmnalysgdqrk-microscheme-0.9.3`

Started the remaining two builds just now, I'll just edit this message when they are finished.
