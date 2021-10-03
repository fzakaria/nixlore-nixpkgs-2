From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Sun, 03 Oct 2021 12:29:30 +0000
Message-ID: <136909.rc720821464@nixpkgs.nixlore.dev>
In-Reply-To: <136909.patch.2ddc335e6f32@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev> <136909.patch.2ddc335e6f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#discussion_r720821464
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/liquidsoap.nix b/nixos/modules/services/audio/liquidsoap.nix
> @@ -39,9 +39,9 @@ in
> [...]
>  
>        example = {
> -        myStream1 = literalExample "\"/etc/liquidsoap/myStream1.liq\"";
> -        myStream2 = literalExample "./myStream2.liq";
> -        myStream3 = literalExample "\"out(playlist(\\\"/srv/music/\\\"))\"";
> +        myStream1 = "/etc/liquidsoap/myStream1.liq";
> +        myStream2 = literalExpression "./myStream2.liq";
> +        myStream3 = "out(playlist(\"/srv/music/\"))";

Does this work?
