From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfilezilla: 0.41.0 -> 0.45.0; filezilla: 3.63.1 -> 3.66.4
Date: Tue, 02 Jan 2024 11:11:53 +0000
Message-ID: <231828.rc1439352752@nixpkgs.nixlore.dev>
In-Reply-To: <231828.patch.ac462d20a6c0@nixpkgs.nixlore.dev>
References: <231828@nixpkgs.nixlore.dev> <231828.patch.ac462d20a6c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231828#discussion_r1439352752
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ftp/filezilla/default.nix b/pkgs/applications/networking/ftp/filezilla/default.nix
> @@ -19,11 +19,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "filezilla";
> -  version = "3.63.1";
> +  version = "3.64.0";

Would you mind updating to 3.66.4+ so we can get the mitigation for CVE-2023-48795?
