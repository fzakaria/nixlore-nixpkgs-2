From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] burpsuite-pro: init at 2022.3.4
Date: Tue, 12 Apr 2022 22:06:19 +0000
Message-ID: <168414.rc848909290@nixpkgs.nixlore.dev>
In-Reply-To: <168414.patch.dff8d43909b4@nixpkgs.nixlore.dev>
References: <168414@nixpkgs.nixlore.dev> <168414.patch.dff8d43909b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168414#discussion_r848909290
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2509,7 +2509,9 @@ with pkgs;
>  
>    bukubrow = callPackage ../tools/networking/bukubrow { };
>  
> -  burpsuite = callPackage ../tools/networking/burpsuite {};
> +  burpsuite = callPackage ../tools/networking/burpsuite/community.nix {};
> +
> +  burpsuite-pro = callPackage ../tools/networking/burpsuite/professional.nix {};

Can you use a generic.nix style pattern like [all of these packages](https://i.ckie.dev/Zu4IQzD.txt)? Less code duplication.
