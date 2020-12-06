From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: fix JAVA_HOME
Date: Sun, 06 Dec 2020 23:19:04 +0000
Message-ID: <106065.c739582726@nixpkgs.nixlore.dev>
In-Reply-To: <106065@nixpkgs.nixlore.dev>
References: <106065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106065#issuecomment-739582726
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That version works for me too.

```
$ nix-info -m
warning: unknown setting 'extra-sandbox-paths'
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.8, NixOS, 21.03.20201116.4f3475b (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
warning: unknown setting 'extra-sandbox-paths'
 - version: `nix-env (Nix) 2.4pre20201102_550e11f`
warning: unknown setting 'extra-sandbox-paths'
 - channels(ryantm): `""`
warning: unknown setting 'extra-sandbox-paths'
 - channels(root): `"nixos-19.03pre166987.bc41317e243"`
warning: unknown setting 'extra-sandbox-paths'
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
