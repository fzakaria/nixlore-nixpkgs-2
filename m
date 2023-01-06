From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: Add information about the doDist variable
Date: Fri, 06 Jan 2023 10:40:21 +0000
Message-ID: <208252.rc1063327641@nixpkgs.nixlore.dev>
In-Reply-To: <208252.rc1059301503@nixpkgs.nixlore.dev>
References: <208252@nixpkgs.nixlore.dev> <208252.rc1059301503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208252#discussion_r1063327641
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -837,6 +837,10 @@ The distribution phase is intended to produce a source distribution of the packa
>  
>  #### Variables controlling the distribution phase {#variables-controlling-the-distribution-phase}
>  
> +##### `doDist` {#var-stdenv-doDist}
> +
> +Set to true to enable the distribution phase.
> +

This seems a bit redundant, as it directly precedes the line documenting the behavior https://github.com/NixOS/nixpkgs/blob/9a1d4ccd2ddf7c5cc7d6719c391e9dc3d3d0b28e/doc/stdenv/stdenv.chapter.md?plain=1#L834-L842
