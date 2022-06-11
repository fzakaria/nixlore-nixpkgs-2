From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: markdown option docs
Date: Sat, 11 Jun 2022 00:49:40 +0000
Message-ID: <176146.rc894954957@nixpkgs.nixlore.dev>
In-Reply-To: <176146.patch.320aa2a7910a@nixpkgs.nixlore.dev>
References: <176146@nixpkgs.nixlore.dev> <176146.patch.320aa2a7910a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176146#discussion_r894954957
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -41,6 +41,138 @@ def unpivot(options: Dict[Key, Option]) -> Dict[str, JSON]:
> [...]
> +            return f"<emphasis role=\"strong\">{text}</emphasis>"
> +        def admonition(self, text, kind):
> +            if kind not in admonitions:
> +                raise NotImplementedError(f"admonition {kind} not supported yet")
> +            tag = admonitions[kind]
> +            # we don't keep whitespace here because usually we'll contain only
> +            # a single paragraph and the original docbook string is no longer
> +            # available to restore the trailer.

What do you mean by trailer?
