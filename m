From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeekscript: init at 1.2.1
Date: Tue, 28 Mar 2023 08:07:26 +0000
Message-ID: <223432.rc1150194326@nixpkgs.nixlore.dev>
In-Reply-To: <223432.patch.97e9e9afceaa@nixpkgs.nixlore.dev>
References: <223432@nixpkgs.nixlore.dev> <223432.patch.97e9e9afceaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223432#discussion_r1150194326
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7086,6 +7086,8 @@ with pkgs;
>  
>    zoxide = callPackage ../tools/misc/zoxide { };
>  
> +  zeekscript = callPackage ../tools/security/zeekscript { };

Can you move this to the alphabetically correct location please? (should come right after `zeek`)
