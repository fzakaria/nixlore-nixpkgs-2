From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] consul: 1.8.5 -> 1.8.6
Date: Wed, 25 Nov 2020 21:18:39 +0000
Message-ID: <104916.rc530647409@nixpkgs.nixlore.dev>
In-Reply-To: <104916.patch.8bde0c475a6b@nixpkgs.nixlore.dev>
References: <104916@nixpkgs.nixlore.dev> <104916.patch.8bde0c475a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104916#discussion_r530647409
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/consul/default.nix b/pkgs/servers/consul/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildGoModule rec {
>    pname = "consul";
> -  version = "1.8.0";

Shouldn't the commit message a be `1.8.0 -> 1.8.6` then, making it technically not a cherry-pick but a security upgrade?

Not trying to be pedantic, I was just thinking that it might be odd to have `consul: 1.8.5 -> 1.8.6` in the 20.09 git log when the upgrade is larger than that.

In any case, I approve of the upgrade to the security-fixed version.
