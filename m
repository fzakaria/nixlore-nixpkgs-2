From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apko: init at 0.3.3
Date: Wed, 27 Apr 2022 17:47:47 +0000
Message-ID: <169312.rc860091431@nixpkgs.nixlore.dev>
In-Reply-To: <169312.rc856550163@nixpkgs.nixlore.dev>
References: <169312@nixpkgs.nixlore.dev> <169312.rc856550163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169312#discussion_r860091431
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -219,6 +219,8 @@ with pkgs;
>  
>    fission = callPackage ../development/tools/fission { };
>  
> +  apko = callPackage ../development/tools/apko { };

@06kellyjac Thoughts? Let's just get on with this PR...
