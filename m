From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 21 Jul 2023 12:45:10 +0000
Message-ID: <177272.rc1270636212@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1270636212
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -151,12 +236,40 @@ in {
>          in r // { _undeclared = r; };
>      };
>  
> +  imports = [
> +    (mkRemovedOptionModule ["config" "showDerivationWarnings"] "See `config.problems.matchers` and the respective documentation. Be aware that the semantics have changed!")

Can you reference relevant issues/PRs numbers in that message or even links?
