From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: Add information about the doDist variable
Date: Fri, 06 Jan 2023 00:23:51 +0000
Message-ID: <208252.rc1063002118@nixpkgs.nixlore.dev>
In-Reply-To: <208252.rc1059301503@nixpkgs.nixlore.dev>
References: <208252@nixpkgs.nixlore.dev> <208252.rc1059301503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208252#discussion_r1063002118
X-GitHub-Login: AndersonTorres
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

Add this as part of the explanation: "By default, `distPhase` is skipped when `doDist` is not set".
