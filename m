From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termscp: 0.11.2 -> 0.12.2
Date: Wed, 04 Oct 2023 01:36:03 +0000
Message-ID: <258850.rc1345052706@nixpkgs.nixlore.dev>
In-Reply-To: <258850.patch.57ce94752859@nixpkgs.nixlore.dev>
References: <258850@nixpkgs.nixlore.dev> <258850.patch.57ce94752859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258850#discussion_r1345052706
X-GitHub-Login: fabaff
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

What wrong with the current description? I don't think that's a good idea to add emojis to `description`.
