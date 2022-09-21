From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws: remove, recommend `awscli` / `awscli2`
Date: Wed, 21 Sep 2022 11:52:11 +0000
Message-ID: <176707.rc976409460@nixpkgs.nixlore.dev>
In-Reply-To: <176707.patch.0b3cca99a167@nixpkgs.nixlore.dev>
References: <176707@nixpkgs.nixlore.dev> <176707.patch.0b3cca99a167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176707#discussion_r976409460
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -176,6 +176,8 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>    `python3.pkgs.influxgraph` packages, have been removed due to lack of upstream
>    maintenance.
>  
> +- The `aws` package has been removed due to being abandoned by the upstream. It is recmomended to use `awscli` or `awscli2` instead.

```suggestion
- The `aws` package has been removed due to being abandoned by the upstream. It is recommended to use `awscli` or `awscli2` instead.
```
