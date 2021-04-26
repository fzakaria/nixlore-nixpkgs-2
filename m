From: "chrispickard" <chrispickard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IntelliJ IDEA Ultimate 2021.1 crashes on startup
Date: Mon, 26 Apr 2021 15:01:49 +0000
Message-ID: <119618.c826906761@nixpkgs.nixlore.dev>
In-Reply-To: <119618@nixpkgs.nixlore.dev>
References: <119618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119618#issuecomment-826906761
X-GitHub-Login: chrispickard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey everyone,
sorry I was out essentially all last week, however whatever work you all did took care of it. I'm on

```
» nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.29, NixOS, 21.05pre284548.1fe6ed37fd9 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(chris.pickard): `"home-manager"`
 - channels(root): `"nixos-21.05pre284548.1fe6ed37fd9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

and it is working again.

@Tchekda: Are you still having the same issue? if it's fixed feel free to close this issue
