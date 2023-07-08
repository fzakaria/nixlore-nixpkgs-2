From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disk-inventory-x: init at 1.3
Date: Sat, 08 Jul 2023 11:40:23 +0000
Message-ID: <242069.rc1257240491@nixpkgs.nixlore.dev>
In-Reply-To: <242069.patch.10df97fcdabf@nixpkgs.nixlore.dev>
References: <242069@nixpkgs.nixlore.dev> <242069.patch.10df97fcdabf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242069#discussion_r1257240491
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/disk-inventory-x/default.nix b/pkgs/tools/filesystems/disk-inventory-x/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Disk usage utility for Mac OS X";
> +    homepage = "https://www.derlien.com";
> +    license = licenses.gpl3Plus;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with maintainers; [ emilytrau Enzime ];
> +    platforms = platforms.darwin;

Doesn't run on `aarch64-darwin`
