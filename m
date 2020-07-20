From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: 0.12.0 -> 0.12.1
Date: Mon, 20 Jul 2020 19:46:17 +0000
Message-ID: <93551.rc457650832@nixpkgs.nixlore.dev>
In-Reply-To: <93551.patch.91ec677264e8@nixpkgs.nixlore.dev>
References: <93551@nixpkgs.nixlore.dev> <93551.patch.91ec677264e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93551#discussion_r457650832
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/minikube/default.nix b/pkgs/applications/networking/cluster/minikube/default.nix
> @@ -13,13 +13,13 @@ buildGoModule rec {
>    pname = "minikube";
>    version = "1.12.0";

You forgot to change the version here
