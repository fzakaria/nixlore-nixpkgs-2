From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: add support for flakes
Date: Fri, 04 Sep 2020 04:58:30 +0000
Message-ID: <95194.rc483386633@nixpkgs.nixlore.dev>
In-Reply-To: <95194.rc482036430@nixpkgs.nixlore.dev>
References: <95194@nixpkgs.nixlore.dev> <95194.rc482036430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95194#discussion_r483386633
X-GitHub-Login: ju1m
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

I've wrapped it in `<optional>` which wraps with `[]` when rendered in manpages.
