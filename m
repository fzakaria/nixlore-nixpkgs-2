From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtwitch: init at 2.6.0
Date: Mon, 12 Dec 2022 07:54:36 +0000
Message-ID: <200148.rc1045496962@nixpkgs.nixlore.dev>
In-Reply-To: <200148.rc1044458776@nixpkgs.nixlore.dev>
References: <200148@nixpkgs.nixlore.dev> <200148.rc1044458776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200148#discussion_r1045496962
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/wtwitch/default.nix b/pkgs/tools/video/wtwitch/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +        streamlink
> +      ])}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Terminal user interface for Twitch";
> +    homepage = "https://github.com/krathalan/wtwitch";
> +    license = licenses.gpl3;

I thought so as https://nixos.org/manual/nixpkgs/unstable/#reviewing-contributions-new-packages says "Platforms should be set (or the package will not get binary substitutes).".
