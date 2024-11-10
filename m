From: "r17x" <r17x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbar: init at 2.1.7-beta
Date: Sun, 10 Nov 2024 19:46:44 +0000
Message-ID: <209794.rc1835768539@nixpkgs.nixlore.dev>
In-Reply-To: <209794.rc1835766581@nixpkgs.nixlore.dev>
References: <209794@nixpkgs.nixlore.dev> <209794.rc1835766581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209794#discussion_r1835768539
X-GitHub-Login: r17x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xb/xbar/package.nix b/pkgs/by-name/xb/xbar/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Put the output from any script or program into your macOS Menu Bar (the BitBar reboot)";
> +    homepage = "https://xbarapp.com/";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    platforms = platforms.darwin;
> +    maintainers = with maintainers; [ r17x ];
> +    license = licenses.mit;

Done
