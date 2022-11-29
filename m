From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sony-headphones-client: fix build for aarch64
Date: Tue, 29 Nov 2022 22:19:41 +0000
Message-ID: <201971.rc1035340495@nixpkgs.nixlore.dev>
In-Reply-To: <201971.rc1033630273@nixpkgs.nixlore.dev>
References: <201971@nixpkgs.nixlore.dev> <201971.rc1033630273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201971#discussion_r1035340495
X-GitHub-Login: Stunkymonkey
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

I feel this is the least effort solution. Otherwise I will have to cleanup later...
(Additionally the original patch from github can not be reuesed due to the different `sourceRoot`)
