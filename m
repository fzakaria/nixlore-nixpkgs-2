From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sun, 20 Feb 2022 09:37:58 +0000
Message-ID: <160960.rc810596531@nixpkgs.nixlore.dev>
In-Reply-To: <160960.patch.c93ecc38bde6@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev> <160960.patch.c93ecc38bde6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#discussion_r810596531
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -737,7 +737,6 @@ mapAliases ({
>    mpd_clientlib = libmpdclient; # Added 2021-02-11
>    mpich2 = mpich; # Added 2018-08-06
>    msf = metasploit; # Added 2018-04-25
> -  multimc = throw "multimc was removed from nixpkgs; use polymc instead (see https://github.com/NixOS/nixpkgs/pull/154051 for more information)"; # Added 2022-01-08

Should be restored. Could add a note to view the release notes instead of linking to the PR.
