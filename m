From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: add support for flakes
Date: Wed, 02 Sep 2020 12:41:25 +0000
Message-ID: <95194.rc482036430@nixpkgs.nixlore.dev>
In-Reply-To: <95194.patch.c6a3a0f4f59b@nixpkgs.nixlore.dev>
References: <95194@nixpkgs.nixlore.dev> <95194.patch.c6a3a0f4f59b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95194#discussion_r482036430
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/man-nixos-rebuild.xml b/nixos/doc/manual/man-nixos-rebuild.xml
> @@ -521,7 +521,7 @@
> 
>     <varlistentry>
>      <term>
> -     <option>--flake</option> <replaceable>flake-uri</replaceable>[<replaceable>name</replaceable>]
> +     <option>--flake</option> <replaceable>flake-uri</replaceable>#<replaceable>name</replaceable>

```suggestion
     <option>--flake</option> <replaceable>flake-uri</replaceable>[#<replaceable>name</replaceable>]
```
The attribute is optional (it defaults to `nixosConfigurations.<hostname>`).
