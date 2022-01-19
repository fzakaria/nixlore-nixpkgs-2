From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pifi: remove
Date: Wed, 19 Jan 2022 08:06:25 +0000
Message-ID: <155569.rc787441866@nixpkgs.nixlore.dev>
In-Reply-To: <155569.patch.7c9a5d32dbb7@nixpkgs.nixlore.dev>
References: <155569@nixpkgs.nixlore.dev> <155569.patch.7c9a5d32dbb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155569#discussion_r787441866
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -742,6 +742,7 @@ mapAliases ({
>    pidginotr = pidgin-otr; # added 2018-01-08
>    pidginsipe = pidgin-sipe; # added 2018-01-08
>    pidginwindowmerge = pidgin-window-merge; # added 2018-01-08
> +  pifi = throw "pifi has been removed from nixpkgs, as it is no longer developed";

```suggestion
  pifi = throw "pifi has been removed from nixpkgs, as it is no longer developed."; # added 2022-01-19
```
