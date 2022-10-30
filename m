From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: enable sysvsem by default
Date: Sun, 30 Oct 2022 11:33:24 +0000
Message-ID: <193921.rc1008837784@nixpkgs.nixlore.dev>
In-Reply-To: <193921.rc1008836962@nixpkgs.nixlore.dev>
References: <193921@nixpkgs.nixlore.dev> <193921.rc1008836962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193921#discussion_r1008837784
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/8.0.nix b/pkgs/development/interpreters/php/8.0.nix
> @@ -42,6 +42,7 @@ base.withExtensions ({ all, ... }: with all; ([
>    sockets
>    soap
>    sodium
> +  sysvsem

I think we prefer the ability to be able to disable extensions, where practical, to be able to have truly minimal PHP.
