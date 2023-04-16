From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-2-tod1-goodix-550a: init at 0.0.9
Date: Sun, 16 Apr 2023 00:35:21 +0000
Message-ID: <226056.rc1167672510@nixpkgs.nixlore.dev>
In-Reply-To: <226056.patch.057da8964d58@nixpkgs.nixlore.dev>
References: <226056@nixpkgs.nixlore.dev> <226056.patch.057da8964d58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226056#discussion_r1167672510
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-2-tod1-goodix-550a/default.nix b/pkgs/development/libraries/libfprint-2-tod1-goodix-550a/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Goodix 550a driver module for libfprint-2-tod Touch OEM Driver (from Lenovo)";
> +    homepage = "https://support.lenovo.com/us/en/downloads/ds560884-goodix-fingerprint-driver-for-linux-thinkpad-e14-gen-4-e15-gen-4";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.unfree;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ utkarshgupta137 ];

Please add yourself as a maintainer by adding an alphabetically sorted entry to `maintainers/maintainer-list.nix` and commit this change into a separate commit with the message ``maintainers: add NAME`` into this PR.
