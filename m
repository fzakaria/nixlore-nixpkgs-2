From: "dominikh" <dominikh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotraceui: init at 0.1.0
Date: Fri, 31 Mar 2023 09:17:03 +0000
Message-ID: <224032.rc1154236642@nixpkgs.nixlore.dev>
In-Reply-To: <224032.rc1154225915@nixpkgs.nixlore.dev>
References: <224032@nixpkgs.nixlore.dev> <224032.rc1154225915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224032#discussion_r1154236642
X-GitHub-Login: dominikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26782,6 +26782,11 @@ with pkgs;
>  
>    gosec = callPackage ../development/tools/gosec { };
>  
> +  gotraceui = callPackage ../development/tools/gotraceui {
> +    inherit (darwin.apple_sdk) MacOSX-SDK;

Like I said, I copied the Darwin dependencies from Gio's Nix flake, the GUI framework I use. I know nothing about macOS development myself. It's possible that the requirement is superfluous, but I have no way of testing that.
