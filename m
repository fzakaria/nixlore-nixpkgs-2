From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.14.0 -> 1.15.1
Date: Thu, 08 Apr 2021 18:51:56 +0000
Message-ID: <118647.rc610003281@nixpkgs.nixlore.dev>
In-Reply-To: <118647.patch.6378cdebada6@nixpkgs.nixlore.dev>
References: <118647@nixpkgs.nixlore.dev> <118647.patch.6378cdebada6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118647#discussion_r610003281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -728,6 +728,7 @@ mapAliases ({
>    sup = throw "sup was deprecated on 2019-09-10: abandoned by upstream";
>    swfdec = throw "swfdec has been removed as broken and unmaintained."; # added 2020-08-23
>    swtpm-tpm2 = swtpm; # added 2021-02-26
> +  syncthing-cli = throw "syncthing-cli is now included in the syncthing package"; # added 2021-04-06

Can we point this to to syncthing?
