From: "hdhog" <hdhog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] battop: init a version 0.2.4
Date: Thu, 12 Aug 2021 16:41:22 +0000
Message-ID: <133012.rc687912206@nixpkgs.nixlore.dev>
In-Reply-To: <133012.rc684710742@nixpkgs.nixlore.dev>
References: <133012@nixpkgs.nixlore.dev> <133012.rc684710742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133012#discussion_r687912206
X-GitHub-Login: hdhog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/battop/default.nix b/pkgs/tools/system/battop/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  # https://github.com/svartalf/rust-battop/issues/11
> +  cargoPatches = [ ./battery.patch ];
> +
> +  cargoSha256 = "0ipmnrn6lmf6rqzsqmaxzy9lblrxyrxzkji968356nxxmwzfbfvh";
> +
> +  doCheck = false;

it's my mistake, fixed
