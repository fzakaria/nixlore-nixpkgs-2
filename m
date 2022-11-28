From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sony-headphones-client: fix build for aarch64
Date: Mon, 28 Nov 2022 14:42:32 +0000
Message-ID: <201971.rc1033630273@nixpkgs.nixlore.dev>
In-Reply-To: <201971.patch.7fa49a7ccb49@nixpkgs.nixlore.dev>
References: <201971@nixpkgs.nixlore.dev> <201971.patch.7fa49a7ccb49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201971#discussion_r1033630273
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sony-headphones-client/default.nix b/pkgs/applications/audio/sony-headphones-client/default.nix
> @@ -7,8 +7,9 @@ stdenv.mkDerivation rec {
> [...]
>      owner = "Plutoberth";
>      repo = "SonyHeadphonesClient";
> -    rev = "v${version}";
> -    hash = "sha256-0DQanrglJiGsN8qQ5KxkL8I+Fpt1abeeuKiM8v9GclM=";
> +    #rev = "v${version}";
> +    rev = "c8f60c030bfe1987415d05241a6839648d40b358";
> +    hash = "sha256-xRbPFaPlO5hyDQJyM4Pf56icRcJAL9H46Ep+hcl3DUg=";
>      fetchSubmodules = true;

Can we fetch this as a patch instead of touching that logic?
