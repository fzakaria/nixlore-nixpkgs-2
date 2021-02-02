From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: 20200821 -> 20210202
Date: Tue, 02 Feb 2021 12:32:51 +0000
Message-ID: <111645.rc568565502@nixpkgs.nixlore.dev>
In-Reply-To: <111645.patch.a430b661843a@nixpkgs.nixlore.dev>
References: <111645@nixpkgs.nixlore.dev> <111645.patch.a430b661843a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111645#discussion_r568565502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iputils/default.nix b/pkgs/os-specific/linux/iputils/default.nix
> @@ -6,7 +6,7 @@
>  with lib;

I would prefer if the with would be removed and lib put where needed.
