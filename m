From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubebuilder: add shell completion, version test
Date: Sun, 25 Sep 2022 23:36:06 +0000
Message-ID: <192432.rc979476402@nixpkgs.nixlore.dev>
In-Reply-To: <192432.patch.1327c48bb780@nixpkgs.nixlore.dev>
References: <192432@nixpkgs.nixlore.dev> <192432.patch.1327c48bb780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192432#discussion_r979476402
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubebuilder/default.nix b/pkgs/applications/networking/cluster/kubebuilder/default.nix
> @@ -17,32 +20,47 @@ buildGoModule rec {
> [...]
>      sha256 = "sha256-nLjmz9OakBLTBWdYA6czgtJmCuP96abNwLcLZo+yZ48=";
>    };
> +
>    vendorSha256 = "sha256-xljLDwubwr6rZ/ZpW9/WithClaMo88ivlBhWFb0iAvo=";
>  
>    subPackages = ["cmd"];
>  
> +  allowGoReference = true;

TIL
