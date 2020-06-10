From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamster: init at 3.0.2
Date: Wed, 10 Jun 2020 14:15:52 +0000
Message-ID: <90051.rc438156375@nixpkgs.nixlore.dev>
In-Reply-To: <90051.patch.9c95e8150ab9@nixpkgs.nixlore.dev>
References: <90051@nixpkgs.nixlore.dev> <90051.patch.9c95e8150ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90051#discussion_r438156375
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19996,6 +19996,8 @@ in
>  
>    hakuneko = callPackage ../tools/misc/hakuneko { };
>  
> +  hamster-time-tracker = callPackage ../applications/misc/hamster-time-tracker { };

Maybe rename this to hamster: https://github.com/projecthamster/hamster/compare/43fdc888aedb70aef99e9fab5f5e3e7c84b764bc%5E...43fdc888aedb70aef99e9fab5f5e3e7c84b764bc
