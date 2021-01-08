From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] profiteur: jailbreak and un-break
Date: Fri, 08 Jan 2021 13:01:48 +0000
Message-ID: <108452.rc553930497@nixpkgs.nixlore.dev>
In-Reply-To: <108452.patch.8ff0049baf84@nixpkgs.nixlore.dev>
References: <108452@nixpkgs.nixlore.dev> <108452.patch.8ff0049baf84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108452#discussion_r553930497
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1552,4 +1552,8 @@ self: super: {
>    servant-client      = doJailbreak super.servant-client;
>    servant-client-core = doJailbreak super.servant-client-core;
>  
> +  # overly strict dependency on aeson
> +  # https://github.com/jaspervdj/profiteur/issues/33
> +  profiteur = doJailbreak (super.profiteur);

```suggestion
  profiteur = doJailbreak super.profiteur;
```
