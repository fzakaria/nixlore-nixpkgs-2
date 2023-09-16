From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperlink: init at 0.1.31
Date: Sat, 16 Sep 2023 08:48:46 +0000
Message-ID: <255416.rc1327933892@nixpkgs.nixlore.dev>
In-Reply-To: <255416.r1629936325@nixpkgs.nixlore.dev>
References: <255416@nixpkgs.nixlore.dev> <255416.r1629936325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255416#discussion_r1327933892
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7701,6 +7701,8 @@ with pkgs;
>  
>    evtx = callPackage ../tools/security/evtx { };
>  
> +  hyperlink = callPackage ../development/tools/hyperlink { };

Use the new [pkgs/by-name](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name) format
