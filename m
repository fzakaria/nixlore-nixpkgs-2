From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/doc: Convert more articles to CommonMark
Date: Sat, 11 Sep 2021 21:58:42 +0000
Message-ID: <137082.rc706694459@nixpkgs.nixlore.dev>
In-Reply-To: <137082.rc706646546@nixpkgs.nixlore.dev>
References: <137082@nixpkgs.nixlore.dev> <137082.rc706646546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137082#discussion_r706694459
X-GitHub-Login: rnhmjoj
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

I don't think it's valid commonmark: It's a pandoc extension called `fenced_divs`.
In this case it should be equivalent to ``.
I count at least 30 occurences in `doc`, not sure how this will work after we switch away from pandoc.
