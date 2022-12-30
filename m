From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: Add information about the doDist variable
Date: Fri, 30 Dec 2022 09:06:16 +0000
Message-ID: <208252.rc1059301503@nixpkgs.nixlore.dev>
In-Reply-To: <208252.patch.540c14338d1d@nixpkgs.nixlore.dev>
References: <208252@nixpkgs.nixlore.dev> <208252.patch.540c14338d1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208252#discussion_r1059301503
X-GitHub-Login: bjornfor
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

What's the default value? Is there a corresponding "dont*"  variable?
