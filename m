From: "Zaechus" <Zaechus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] init at 2.0.0 Fuchsia Pop
Date: Tue, 14 Mar 2023 03:58:05 +0000
Message-ID: <221034.rc1134906348@nixpkgs.nixlore.dev>
In-Reply-To: <221034.rc1134472954@nixpkgs.nixlore.dev>
References: <221034@nixpkgs.nixlore.dev> <221034.rc1134472954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221034#discussion_r1134906348
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39559,4 +39559,5 @@ with pkgs;
>    udict = callPackage ../applications/misc/udict { };
>  
>    duden = callPackage ../applications/misc/duden { };
> +  fuchsia-pop = callPackage ../cursor/fuchsia-pop

You're right I missed that.
