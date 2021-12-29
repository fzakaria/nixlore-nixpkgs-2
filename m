From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Wed, 29 Dec 2021 00:29:30 +0000
Message-ID: <133984.rc776112110@nixpkgs.nixlore.dev>
In-Reply-To: <133984.rc729508766@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.rc729508766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r776112110
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -94,105 +138,1212 @@ in
> [...]
> +              for users in this group.
> +            '';
> +            type = types.str;
> +            default = "postfix";
> +          };
> +        };
> +
> +        options."man.sr.ht" = commonServiceSettings "man" // {

If this is a bug in Sourcehut, please [report it upstream](https://lists.sr.ht/~sircmpwn/sr.ht-discuss). `oauth2.py` [has caused me some problems before too](https://lists.sr.ht/~sircmpwn/sr.ht-dev/%3C20210819052935.cdx4pm5ddoygmvkb%40sourcephile.fr%3E)
