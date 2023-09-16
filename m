From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann_c_client: Optional TLS support & other changes
Date: Sat, 16 Sep 2023 14:46:31 +0000
Message-ID: <243131.c1722245444@nixpkgs.nixlore.dev>
In-Reply-To: <243131@nixpkgs.nixlore.dev>
References: <243131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243131#issuecomment-1722245444
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 243131` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- `collectd`
- `riemann_c_client`
- `riemann_c_client.bin`
- `riemann_c_client.dev`
- `riemann_c_client.override (old: { withGnuTLS = true; })`
- `riemann_c_client.override (old: { withWolfSSL = true; })`
- `syslogng`
- `syslogng.man`

---

- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored
