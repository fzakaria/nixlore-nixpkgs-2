From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keter: 2.0 -> 2.1
Date: Thu, 08 Jun 2023 21:41:15 +0000
Message-ID: <225877.rc1223575508@nixpkgs.nixlore.dev>
In-Reply-To: <225877.rc1223539287@nixpkgs.nixlore.dev>
References: <225877@nixpkgs.nixlore.dev> <225877.rc1223539287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225877#discussion_r1223575508
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -1,53 +1,77 @@
> [...]
>  {
>    meta = {
>      maintainers = with lib.maintainers; [ jappie ];
>    };
>  
> +  imports = [
> +    (lib.mkRenamedOptionModule
> +      [ "services" "keter" "keterRoot"]

I put these on one line
