From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixie: remove
Date: Wed, 04 May 2022 08:19:39 +0000
Message-ID: <169664.rc864565037@nixpkgs.nixlore.dev>
In-Reply-To: <169664.patch.ffa38b7712d0@nixpkgs.nixlore.dev>
References: <169664@nixpkgs.nixlore.dev> <169664.patch.ffa38b7712d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169664#discussion_r864565037
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -924,6 +925,7 @@ mapAliases ({
>    pgadmin3 = throw "pgadmin3 was removed for being unmaintained, use pgadmin4 instead."; # Added 2022-03-30
>    pgp-tools = throw "'pgp-tools' has been renamed to/replaced by 'signing-party'"; # Converted to throw 2022-02-22
>    pg_tmp = throw "'pg_tmp' has been renamed to/replaced by 'ephemeralpg'"; # Converted to throw 2022-02-22
> +  pixie = throw "pixie has been removed: abandoned by upstream"; # Added 2022-04-21

Would be nice to amend this message with how to install it instead; possibly pointing to NUR.
