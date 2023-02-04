From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tvbrowser: fix, update, build from source, add small test
Date: Sat, 04 Feb 2023 17:05:46 +0000
Message-ID: <210902.rc1096561450@nixpkgs.nixlore.dev>
In-Reply-To: <210902.rc1096553191@nixpkgs.nixlore.dev>
References: <210902@nixpkgs.nixlore.dev> <210902.rc1096553191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210902#discussion_r1096561450
X-GitHub-Login: Yarny0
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

Thanks for all your comments (and for dealing with the Github online interface).

I hope I applied all of them correctly.  Up to this one, which I don't understand: Is there an 80-char limit?  per line?  Did I violate it?
