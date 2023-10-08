From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonsai: init at 1.0.2
Date: Sun, 08 Oct 2023 05:24:17 +0000
Message-ID: <233892.rc1349628852@nixpkgs.nixlore.dev>
In-Reply-To: <233892@nixpkgs.nixlore.dev>
References: <233892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233892#discussion_r1349628852
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hare-json/default.nix b/pkgs/development/libraries/hare-json/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "hare-json";
> +  version = "unstable-2023-02-25";
> +
> +  src = fetchFromSourcehut {
> +    owner = "~sircmpwn";
> +    repo = pname;
> +    rev = "57b96f905e2b99f4b4d5f273a22dc3bc7c796513";
> +    hash = "sha256-q/e8iFawECDi2T72Nbp9Nk3vzmMdup9vgyS3vhYUFEM=";

up to 99ae40eacc19253495949301000372adf8c3f504 works on current hare version in nixpkgs, you can bump it
