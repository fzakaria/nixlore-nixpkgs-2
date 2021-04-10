From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.14.0 -> 1.15.1
Date: Sat, 10 Apr 2021 18:07:17 +0000
Message-ID: <118647.rc611075655@nixpkgs.nixlore.dev>
In-Reply-To: <118647.rc610003281@nixpkgs.nixlore.dev>
References: <118647@nixpkgs.nixlore.dev> <118647.rc610003281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118647#discussion_r611075655
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -728,6 +728,7 @@ mapAliases ({
>    sup = throw "sup was deprecated on 2019-09-10: abandoned by upstream";
>    swfdec = throw "swfdec has been removed as broken and unmaintained."; # added 2020-08-23
>    swtpm-tpm2 = swtpm; # added 2021-02-26
> +  syncthing-cli = throw "syncthing-cli is now included in the syncthing package"; # added 2021-04-06

Done
