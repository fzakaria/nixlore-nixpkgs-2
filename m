From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: version 20.10.2, using --host=fd:// gives socket error
Date: Mon, 01 Feb 2021 15:50:34 +0000
Message-ID: <111578.c770955680@nixpkgs.nixlore.dev>
In-Reply-To: <111578@nixpkgs.nixlore.dev>
References: <111578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111578#issuecomment-770955680
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unable to reproduce this on my system with following configuration:
```nix
{ ... }: {
    # ... snip ...
    virtualisation.docker.enable = true;
}
```
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.93, NixOS, 21.03pre267299.5ff6700bb82 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre267299.5ff6700bb82"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
