From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tvbrowser: fix, update, build from source, add small test
Date: Sat, 04 Feb 2023 15:59:35 +0000
Message-ID: <210902.rc1096553191@nixpkgs.nixlore.dev>
In-Reply-To: <210902.patch.e2e9dc92d86a@nixpkgs.nixlore.dev>
References: <210902@nixpkgs.nixlore.dev> <210902.patch.e2e9dc92d86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210902#discussion_r1096553191
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tvbrowser/default.nix b/pkgs/applications/misc/tvbrowser/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    homepage = "https://www.tvbrowser.org/";
> +    sourceProvenance = with sourceTypes; [ binaryBytecode fromSource ];
> +    license = licenses.gpl3Plus;
> +    mainProgram = pname;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ jfrankenau yarny ];
> +    longDescription = ''
> +      TV-Browser shows TV program data arranged like in printed

80-char limit.
