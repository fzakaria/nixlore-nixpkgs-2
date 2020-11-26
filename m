From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/go: convert to markdown
Date: Thu, 26 Nov 2020 12:42:25 +0000
Message-ID: <105025.rc531003482@nixpkgs.nixlore.dev>
In-Reply-To: <105025.rc530974760@nixpkgs.nixlore.dev>
References: <105025@nixpkgs.nixlore.dev> <105025.rc530974760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105025#discussion_r531003482
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -0,0 +1,156 @@
> [...]
> +    repo = "pet";
> +    rev = "v${version}";
> +    sha256 = "0m2fzpqxk7hrbxsgqplkg7h2p7gv6s1miymv3gvw0cz039skag0s";
> +  };
> +
> +  vendorSha256 = "1879j77k96684wi554rkjxydrj8g3hpp0kvxz03sd8dmwr3lh83j"; # (<co xml:id='ex-buildGoModule-1' />
> +
> +  runVend = true; <co xml:id='ex-buildGoModule-2' />

One of the proposed markdown implementations was [MDX](https://mdxjs.com/), which would allow us to use markdown while still using XML tags for things we want to express that are not expressible in markdown.

For now, we could keep the code listings containing callouts as DocBook elements (keeping the necessary evil localized) and resolve it later when a markdown implementation is chosen.
