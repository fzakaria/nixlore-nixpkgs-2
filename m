From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colima: embed version and git revision
Date: Sun, 22 May 2022 18:32:36 +0000
Message-ID: <173914.rc878909054@nixpkgs.nixlore.dev>
In-Reply-To: <173914.rc878751871@nixpkgs.nixlore.dev>
References: <173914@nixpkgs.nixlore.dev> <173914.rc878751871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173914#discussion_r878909054
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -14,13 +14,25 @@ buildGoModule rec {
>      owner = "abiosoft";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-g7q2DmtyArtW7Ii2XF5umXQ0+BlCSa1Q7VNNuIuX65k=";
> +    sha256 = "sha256-KYW3gxf21aWnuRHkysOjArzMSNH3m3XDoi6Sic3N+Po=";
> +
> +    # We need the git revision
> +    leaveDotGit = true;

Hah I feel silly right now. Obviously skimmed this, didn't pay attention, and then ended up proposing a similar change in #8567 which is already what you're doing here. >.>
