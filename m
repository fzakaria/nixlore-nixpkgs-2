From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Tue, 04 Apr 2023 12:19:09 +0000
Message-ID: <224366.c1495874904@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1495874904
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A naive `nix build '.#ankisyncd'`on my machine gives me a clearer error too:

```
error: getting status of '/nix/store/53vxgk30fkdv1y6p3q2py74j75js3gn2-source/pkgs/servers/ankisyncd/Cargo.lock': No such file or directory
```
