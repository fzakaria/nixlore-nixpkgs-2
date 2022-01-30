From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airwindows: init at unstable-2022-01-29
Date: Sun, 30 Jan 2022 00:15:42 +0000
Message-ID: <123954.rc795107078@nixpkgs.nixlore.dev>
In-Reply-To: <123954.rc795106509@nixpkgs.nixlore.dev>
References: <123954@nixpkgs.nixlore.dev> <123954.rc795106509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123954#discussion_r795107078
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/airwindows/default.nix b/pkgs/applications/audio/airwindows/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Handsewn bespoke linuxvst plugins";
> +    homepage = "http://www.airwindows.com/airwindows-linux/";
> +    # airwindows is mit, but the vst sdk is unfree
> +    license = licenses.unfree;

Thanks for the feedback. I'm working on your other points, but wanted to ask some clarification on this one.
Afaik a pkg can only have a single license, right?
So the license of the pkg as a whole is unfree, IIUC.
Did I misunderstand?
