From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:14:31 +0000
Message-ID: <146515.rc754674587@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754674587
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/development/sources.chapter.xml b/nixos/doc/manual/from_md/development/sources.chapter.xml
> @@ -72,19 +72,21 @@ $ git merge origin/nixos-17.03
>      If you want <literal>nix-env</literal> to use the expressions in
>      <literal>/my/sources</literal>, use
>      <literal>nix-env -f /my/sources/nixpkgs</literal>, or change the
> -    default by adding a symlink in <literal>~/.nix-defexpr</literal>:
> +    default by adding a symlink in
> +    <literal>$XDG_DATA_HOME/nix/defexpr</literal> (or the legacy

```suggestion
    <literal>$XDG_STATE_HOME/nix/defexpr</literal> (or the legacy
```
