From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscord-installer: 1.0.0-beta -> 1.1.1
Date: Tue, 24 May 2022 22:36:09 +0000
Message-ID: <153681.rc881025479@nixpkgs.nixlore.dev>
In-Reply-To: <153681.patch.1bb6c04ea225@nixpkgs.nixlore.dev>
References: <153681@nixpkgs.nixlore.dev> <153681.patch.1bb6c04ea225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153681#discussion_r881025479
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/betterdiscord-installer/default.nix b/pkgs/tools/misc/betterdiscord-installer/default.nix
> @@ -1,12 +1,12 @@
> [...]
> -  version = "1.0.0-beta";
> +  version = "1.1.1";
>    name = "${pname}-${version}";
>  
>    src = fetchurl {
>      url = "https://github.com/BetterDiscord/Installer/releases/download/v${version}/Betterdiscord-Linux.AppImage";
> -    sha256 = "103acb11qmvjmf6g9lgsfm5jyahfwfdqw0x9w6lmv1hzwbs26dsr";
> +    sha256 = "1198fcbd1c966c47c26a0cbfc774131400ef13a67be9faa70d54506610f44b69";

Incorrect Hash, should be `0sabyh86cl2l1nkzmsbvlq9yy00l2dscggqcdb14fv4n3jyzr60i`
