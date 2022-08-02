From: "jcouyang" <jcouyang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synology-drive-client: multiple changes
Date: Tue, 02 Aug 2022 07:21:46 +0000
Message-ID: <184214.rc935202362@nixpkgs.nixlore.dev>
In-Reply-To: <184214.patch.4a52315a51e8@nixpkgs.nixlore.dev>
References: <184214@nixpkgs.nixlore.dev> <184214.patch.4a52315a51e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184214#discussion_r935202362
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/synology-drive-client/default.nix b/pkgs/applications/networking/synology-drive-client/default.nix
> @@ -1,28 +1,39 @@
> [...]
>    meta = with lib; {
>      description = "Desktop application to synchronize files and folders between the computer and the Synology Drive server.";
>      homepage = "https://www.synology.com/en-global/dsm/feature/drive";
>      license = licenses.unfree;
>      maintainers = with maintainers; [ jcouyang MoritzBoehme ];
>      platforms = [ "x86_64-linux" "x86_64-darwin" ];
>    };
> +  passthru.updateScript = writeScript "update-synology-drive-client" ''

:+1:
