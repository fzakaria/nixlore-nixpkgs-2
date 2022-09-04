From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muon: init at unstable-2022-09-24
Date: Sun, 04 Sep 2022 14:36:10 +0000
Message-ID: <169961.rc962324659@nixpkgs.nixlore.dev>
In-Reply-To: <169961.patch.954d07720abc@nixpkgs.nixlore.dev>
References: <169961@nixpkgs.nixlore.dev> <169961.patch.954d07720abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169961#discussion_r962324659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16720,6 +16720,12 @@ with pkgs;
>  
>    samurai = callPackage ../development/tools/build-managers/samurai { };
>  
> +  muon = callPackage ../development/tools/build-managers/muon { };
> +  muonStandalone = muon.override {
> +    embedSamurai = true;
> +    buildDocs = false;

Why do we not need docs here?
