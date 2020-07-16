From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update google-api-core
Date: Thu, 16 Jul 2020 13:22:17 +0000
Message-ID: <93231.rc455780987@nixpkgs.nixlore.dev>
In-Reply-To: <93231@nixpkgs.nixlore.dev>
References: <93231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93231#discussion_r455780987
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5308,7 +5308,7 @@ in {
>    protobuf = callPackage ../development/python-modules/protobuf {
>      disabled = isPyPy;
>      doCheck = !isPy3k;
> -    protobuf = pkgs.protobuf3_8;
> +    protobuf = pkgs.protobuf3_12;

See https://github.com/NixOS/nixpkgs/pull/91446 for the protobuf version discussion.
