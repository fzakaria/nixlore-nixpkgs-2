From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {partition-manager,libsForQt5.kpmcore}: 3.3.1 -> 4.2.0 and fix build
Date: Wed, 24 Feb 2021 23:29:28 +0000
Message-ID: <114016.rc582380375@nixpkgs.nixlore.dev>
In-Reply-To: <114016.patch.2e024cb867c5@nixpkgs.nixlore.dev>
References: <114016@nixpkgs.nixlore.dev> <114016.patch.2e024cb867c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114016#discussion_r582380375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/partition-manager/default.nix b/pkgs/tools/misc/partition-manager/default.nix
> @@ -1,30 +1,66 @@
> [...]
> +  postFixup = ''
> +    wrapProgram $out/bin/partitionmanager \
> +      --prefix PATH : "${runtimeDeps}"
> +  '';
> +
>    meta = with lib; {
>      description = "KDE Partition Manager";
>      license = licenses.gpl2;

This could be clarified to gpl2Only or gpl2Plus.
