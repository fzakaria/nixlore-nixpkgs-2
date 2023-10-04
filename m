From: "linuxissuper" <linuxissuper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termscp: 0.11.2 -> 0.12.2
Date: Wed, 04 Oct 2023 08:37:49 +0000
Message-ID: <258850.rc1345423572@nixpkgs.nixlore.dev>
In-Reply-To: <258850.rc1345052706@nixpkgs.nixlore.dev>
References: <258850@nixpkgs.nixlore.dev> <258850.rc1345052706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258850#discussion_r1345423572
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/termscp/default.nix b/pkgs/tools/networking/termscp/default.nix
> @@ -49,7 +51,7 @@ rustPlatform.buildRustPackage rec {
>    doCheck = false;
>  
>    meta = with lib; {
> -    description = "Terminal tool for file transfer and explorer";
> +    description = "🖥 A feature rich terminal UI file transfer and explorer with support for SCP/SFTP/FTP/S3/SMB";

nothing wrong, just thought the description from the project is a little more descriptive  
and when one searches for terminal ui and scp, it would show up  
  
regarding the emoji, I hope it's not a problem but I'll remove it anyway
