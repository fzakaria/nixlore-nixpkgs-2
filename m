From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kiwix-tools: init at 3.4.0
Date: Fri, 13 Jan 2023 13:54:04 +0000
Message-ID: <206254.rc1069487235@nixpkgs.nixlore.dev>
In-Reply-To: <206254.rc1065139353@nixpkgs.nixlore.dev>
References: <206254@nixpkgs.nixlore.dev> <206254.rc1065139353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206254#discussion_r1069487235
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kiwix/lib.nix b/pkgs/applications/misc/kiwix/lib.nix
> @@ -51,4 +51,12 @@ stdenv.mkDerivation rec {
> [...]
>    '';
> +
> +  meta = with lib; {
> +    description = "Common code base for all Kiwix ports";
> +    homepage = "https://kiwix.org";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ajs124 colinsane ];

right. It's just that I don't actively use this software and therefore don't look after it. If you do, I'd appreciate you replacing me in meta.maintainers. I can still review and merge them, if nobody else does though.
