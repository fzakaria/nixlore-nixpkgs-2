From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Steam native remove
Date: Wed, 02 Mar 2022 19:35:32 +0000
Message-ID: <161997.rc818033123@nixpkgs.nixlore.dev>
In-Reply-To: <161997.rc815389565@nixpkgs.nixlore.dev>
References: <161997@nixpkgs.nixlore.dev> <161997.rc815389565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161997#discussion_r818033123
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1143,6 +1143,7 @@ mapAliases ({
>    squid4 = squid;  # added 2019-08-22
>    sshfsFuse = throw "'sshfsFuse' has been renamed to/replaced by 'sshfs-fuse'"; # Converted to throw 2022-02-22
>    stanchion = throw "Stanchion was part of riak-cs which is not maintained anymore"; # added 2020-10-14
> +  steam-run-native = steam-run; # added 2022-02-21

I don't feel super strongly either way, but it would probably be a better user experience to have an alias
