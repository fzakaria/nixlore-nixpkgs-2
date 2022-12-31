From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: Add information about the doDist variable
Date: Sat, 31 Dec 2022 17:02:52 +0000
Message-ID: <208252.rc1059663598@nixpkgs.nixlore.dev>
In-Reply-To: <208252.rc1059301503@nixpkgs.nixlore.dev>
References: <208252@nixpkgs.nixlore.dev> <208252.rc1059301503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208252#discussion_r1059663598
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

The default value is "the doDist phase is skipped if the variable is not set". Therefore, there is no dont* variable. For details, see here: https://github.com/NixOS/nixpkgs/blob/9f4143e964bff2d96d2e2c370182b7973a226e07/pkgs/stdenv/generic/setup.sh#L1376
