From: "wayofthepie" <wayofthepie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: convert beam docs to commonmark (see #104962)
Date: Thu, 26 Nov 2020 11:31:42 +0000
Message-ID: <105007.rc530964796@nixpkgs.nixlore.dev>
In-Reply-To: <105007.rc530963933@nixpkgs.nixlore.dev>
References: <105007@nixpkgs.nixlore.dev> <105007.rc530963933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105007#discussion_r530964796
X-GitHub-Login: wayofthepie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -0,0 +1,84 @@
> [...]
> +
> +  ERL_INCLUDE_PATH="${erlang}/lib/erlang/usr/include";
> +}
> +```
> +
> +#### Building in a Shell (for Mix Projects) {building-in-a-shell}
> +
> +Using a `shell.nix` as described (see <xref linkend="creating-a-shell"/>) should just work.

Yip it does, this is from a build with this change:

![image](https://user-images.githubusercontent.com/1102174/100345909-f1245c00-2fda-11eb-9d75-51f263c6da9b.png)
