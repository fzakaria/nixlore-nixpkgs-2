From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Mon, 27 Sep 2021 20:11:31 +0000
Message-ID: <136909.rc717010227@nixpkgs.nixlore.dev>
In-Reply-To: <136909.patch.2ddc335e6f32@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev> <136909.patch.2ddc335e6f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#discussion_r717010227
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/development/option-declarations.section.xml b/nixos/doc/manual/from_md/development/option-declarations.section.xml
> @@ -57,13 +57,27 @@ options = {
> [...]
>          <literal>example</literal>
>        </term>
>        <listitem>
>          <para>
> -          An example value that will be shown in the NixOS manual.
> +          An example value that will be shown in the NixOS manual. Use
> +          the <literal>literalExample</literal> function if the value
> +          should be rendered verbatim.

```suggestion
          should be rendered verbatim as a Nix expression.
```
