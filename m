From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sun, 25 Jul 2021 04:16:02 +0000
Message-ID: <130380.rc676080299@nixpkgs.nixlore.dev>
In-Reply-To: <130380.rc676056050@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.rc676056050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r676080299
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
> @@ -355,7 +359,9 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    maintainers = lib.teams.gnome.members;
>  
> -  mutter328 = throw "Removed as Pantheon is upgraded to mutter334.";
> +  mutter328 = throw "Removed as Pantheon is upgraded to mutter338.";
> +
> +  mutter334 = throw "Removed as Pantheon is upgraded to mutter338.";

There are other aliases in this file, do you mean create a new `pkgs/desktops/gnome/aliases.nix` and move all of the aliases to the file or something else? 🤔
