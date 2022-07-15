From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/label: add validation for system.nixos.label
Date: Fri, 15 Jul 2022 09:25:37 +0000
Message-ID: <181479.rc921986220@nixpkgs.nixlore.dev>
In-Reply-To: <181479.patch.00ef6b2e825e@nixpkgs.nixlore.dev>
References: <181479@nixpkgs.nixlore.dev> <181479.patch.00ef6b2e825e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181479#discussion_r921986220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/label.nix b/nixos/modules/misc/label.nix
> @@ -11,14 +11,18 @@ in
> [...]
>          outputs and boot labels.
> 
>          If you ever wanted to influence the labels in your GRUB menu,
>          this is the option for you.
> 
> +        It can't be any text, so it's expected to have only letters, numbers
> +        and the following symbols: <literal>:</literal>, <literal>_</literal>,
> +        <literal>.</literal> and <literal>-</literal>.

```suggestion
        It can only contain letters, numbers and the following symbols:
        <literal>:</literal>, <literal>_</literal>, <literal>.</literal> and <literal>-</literal>.
```
