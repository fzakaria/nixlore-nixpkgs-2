From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gojsontoyaml: init at unstable-2020-06-02
Date: Thu, 26 Nov 2020 18:06:03 +0000
Message-ID: <102129.rc531175337@nixpkgs.nixlore.dev>
In-Reply-To: <102129.patch.6493ef3de303@nixpkgs.nixlore.dev>
References: <102129@nixpkgs.nixlore.dev> <102129.patch.6493ef3de303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102129#discussion_r531175337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1180,6 +1180,8 @@ in
>  
>    gjo = callPackage ../tools/text/gjo { };
>  
> +  gojsontoyaml = callPackage ../development/tools/gojsontoyaml { };

Please sort this alphabetically?
