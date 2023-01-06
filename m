From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.18.0-rc1-1 -> 1.18.2-0
Date: Fri, 06 Jan 2023 13:16:33 +0000
Message-ID: <208623.rc1063426917@nixpkgs.nixlore.dev>
In-Reply-To: <208623.patch.ea5910f66cdc@nixpkgs.nixlore.dev>
References: <208623@nixpkgs.nixlore.dev> <208623.patch.ea5910f66cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208623#discussion_r1063426917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -1,16 +1,32 @@
> [...]
> +  version = "1.18.0-1";
>  
>    src = fetchurl {
>      name = "${pname}-src-${version}.tar.gz";
>      # see https://codeberg.org/forgejo/forgejo/releases
> -    url = "https://codeberg.org/attachments/976c426a-3e04-49ff-9762-47fab50624a3";
> -    hash = "sha256-kreBMHlMVB1UeG67zMbszGrgjaROateCRswH7GrKnEw=";
> +    url = "https://codeberg.org/attachments/c829784c-3b85-4996-9dc6-09e12e40a93a";

I hope they fix this URL in their fork.
