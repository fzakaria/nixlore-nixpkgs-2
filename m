From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] profiteur: jailbreak and un-break
Date: Tue, 05 Jan 2021 16:55:53 +0000
Message-ID: <108452.rc552061022@nixpkgs.nixlore.dev>
In-Reply-To: <108452.patch.8ff0049baf84@nixpkgs.nixlore.dev>
References: <108452@nixpkgs.nixlore.dev> <108452.patch.8ff0049baf84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108452#discussion_r552061022
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1552,4 +1552,7 @@ self: super: {
>    servant-client      = doJailbreak super.servant-client;
>    servant-client-core = doJailbreak super.servant-client-core;
>  
> +  # overly strict dependency on aeson
> +  profiteur = doJailbreak (super.profiteur);

Is there an upstream issue or pull request which would fix the issue? If yes, it would be nice to link it in the comment here, so it's easy to see when this line can be removed again. If no, it would be great if you could open an issue :)
