From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komga: add module
Date: Sun, 14 Aug 2022 02:31:41 +0000
Message-ID: <186356.rc945219273@nixpkgs.nixlore.dev>
In-Reply-To: <186356.patch.98fd70a4d54d@nixpkgs.nixlore.dev>
References: <186356@nixpkgs.nixlore.dev> <186356.patch.98fd70a4d54d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186356#discussion_r945219273
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -75,6 +75,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [Grafana Tempo](https://www.grafana.com/oss/tempo/), a distributed tracing store. Available as [services.tempo](#opt-services.tempo.enable).
>  
> +- [komga](https://komga.org/), a free and open source comics/mangas media server. Available as [services.komga](#opt-services.komga.enable).

Upstream uses uppercase, we should in this context too.

```suggestion
- [Komga](https://komga.org/), a free and open source comics/mangas media server. Available as [services.komga](#opt-services.komga.enable).
```
