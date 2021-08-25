From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.prometheus-client: enable tests
Date: Wed, 25 Aug 2021 11:27:42 +0000
Message-ID: <126463.rc695660185@nixpkgs.nixlore.dev>
In-Reply-To: <126463.patch.508bb7f42e73@nixpkgs.nixlore.dev>
References: <126463@nixpkgs.nixlore.dev> <126463.patch.508bb7f42e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126463#discussion_r695660185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -57,4 +57,5 @@ mapAliases ({
>    smmap2 = throw "smmap2 has been deprecated, use smmap instead."; # added 2020-03-14
>    topydo = throw "python3Packages.topydo was moved to topydo"; # 2017-09-22
>    websocket_client = websocket-client;
> +  prometheus_client = prometheus-client; # added 2021-06-10

Please sort this alphabetically.
