From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ferretdb: init
Date: Fri, 13 Oct 2023 09:03:10 +0000
Message-ID: <231138.rc1357986704@nixpkgs.nixlore.dev>
In-Reply-To: <231138.patch.f6ba822952b8@nixpkgs.nixlore.dev>
References: <231138@nixpkgs.nixlore.dev> <231138.patch.f6ba822952b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231138#discussion_r1357986704
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -83,6 +83,8 @@
>  - [Honk](https://humungus.tedunangst.com/r/honk), a complete ActivityPub server with minimal setup and support costs.
>    Available as [services.honk](#opt-services.honk.enable).
>  
> +- [ferretdb](https://www.ferretdb.io/), a truly Open Source MongoDB alternative, built on Postgres. Available as [services.ferretdb](options.html#opt-services.ferretdb.enable).

```suggestion
- [ferretdb](https://www.ferretdb.io/), an open-source proxy, converting the MongoDB 6.0+ wire protocol queries to PostgreSQL or SQLite. Available as [services.ferretdb](options.html#opt-services.ferretdb.enable).
```
