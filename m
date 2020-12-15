From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wezterm: add licenses, install extra files, and update to a revision of 20210314
Date: Tue, 15 Dec 2020 19:12:26 +0000
Message-ID: <106976.rc543615995@nixpkgs.nixlore.dev>
In-Reply-To: <106976.patch.9e3e14ffd1aa@nixpkgs.nixlore.dev>
References: <106976@nixpkgs.nixlore.dev> <106976.patch.9e3e14ffd1aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106976#discussion_r543615995
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -55,6 +55,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
>      free = false;
>    };
>  
> +  angle = {
> +    fullName = "ANGLE";
> +    url = "https://github.com/google/angle/blob/master/LICENSE";

This license seems to be `bsd3`, wikipedia also register it as BSD 3 https://en.wikipedia.org/wiki/ANGLE_(software)
