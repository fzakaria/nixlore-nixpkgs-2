From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] varnish: bump, add patches for CVE-2021-36740
Date: Wed, 28 Jul 2021 21:36:09 +0000
Message-ID: <131512.rc678669004@nixpkgs.nixlore.dev>
In-Reply-To: <131512.rc678547134@nixpkgs.nixlore.dev>
References: <131512@nixpkgs.nixlore.dev> <131512.rc678547134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131512#discussion_r678669004
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
> @@ -12,6 +12,8 @@ let
>          inherit sha256;
>        };
>  
> +      patches = extraPatches;

Yeeeeah I was just imagining it becoming unclear in the future if there were some base patches we had to put on all versions... and then it wouldn't be clear whether the list added there would overwrite or extend... so we'd have to rename it and then people out of tree might be overriding it with the old arg name and yknow...
