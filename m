From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/doc: Convert more articles to CommonMark
Date: Sun, 12 Sep 2021 02:09:23 +0000
Message-ID: <137082.rc706729354@nixpkgs.nixlore.dev>
In-Reply-To: <137082.rc706646546@nixpkgs.nixlore.dev>
References: <137082@nixpkgs.nixlore.dev> <137082.rc706646546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137082#discussion_r706729354
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/administration/containers.chapter.md b/nixos/doc/manual/administration/containers.chapter.md
> @@ -0,0 +1,28 @@
> [...]
> +
> +NixOS allows you to easily run other NixOS instances as *containers*.
> +Containers are a light-weight approach to virtualisation that runs
> +software in the container at the same speed as in the host system. NixOS
> +containers share the Nix store of the host, making container creation
> +very efficient.
> +
> +::: {.warning}

We can better highlight the content using this for now. I think it is possible to change this as this is not too hard work, any suggestions? For example, shall I change all

```
::: {.warning}
foo foo foo
:::
```

to

```
**Warning:** foo foo foo
```

and maybe also `::: {.note}`? And any suggestions for handling examples (see #129136)?
