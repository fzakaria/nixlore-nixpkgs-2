From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perccli, storcli: init proprietary HW RAID configuration tools
Date: Wed, 03 Aug 2022 12:38:00 +0000
Message-ID: <177896.rc936611341@nixpkgs.nixlore.dev>
In-Reply-To: <177896.rc935801308@nixpkgs.nixlore.dev>
References: <177896@nixpkgs.nixlore.dev> <177896.rc935801308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177896#discussion_r936611341
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/storcli/default.nix b/pkgs/tools/misc/storcli/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    #eval fixupPhase
> +  '';
> +
> +  meta = with lib; {
> +    description = "Storage Command Line Tool";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ ];

I added myself as maintainer and rebased the branch.
