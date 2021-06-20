From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.5.0
Date: Sun, 20 Jun 2021 22:05:52 +0000
Message-ID: <97365.rc654994917@nixpkgs.nixlore.dev>
In-Reply-To: <97365.rc654745389@nixpkgs.nixlore.dev>
References: <97365@nixpkgs.nixlore.dev> <97365.rc654745389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97365#discussion_r654994917
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25161,6 +25161,8 @@ in
>  
>    protonmail-bridge = callPackage ../applications/networking/protonmail-bridge { };
>  
> +  protege = callPackage ../applications/science/logic/protege { };

Agreed, putting it here was unintentional.
