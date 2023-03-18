From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: add keyd service and test
Date: Sat, 18 Mar 2023 20:23:10 +0000
Message-ID: <221321.rc1141149486@nixpkgs.nixlore.dev>
In-Reply-To: <221321.patch.a2e6f1335bdd@nixpkgs.nixlore.dev>
References: <221321@nixpkgs.nixlore.dev> <221321.patch.a2e6f1335bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221321#discussion_r1141149486
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -57,6 +57,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [QDMR](https://dm3mat.darc.de/qdmr/), a GUI application and command line tool for programming DMR radios [programs.qdmr](#opt-programs.qdmr.enable)
>  
> +- [keyd](https://github.com/rvaiya/keyd), a A key remapping daemon for linux.

```suggestion
- [keyd](https://github.com/rvaiya/keyd), a key remapping daemon for linux. Available as [services.keyd](#opt-services.keyd.enable).
```
