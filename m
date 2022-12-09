From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtwitch: init at 2.6.0
Date: Fri, 09 Dec 2022 13:34:31 +0000
Message-ID: <200148.rc1044458776@nixpkgs.nixlore.dev>
In-Reply-To: <200148.patch.bdca4eb87ed8@nixpkgs.nixlore.dev>
References: <200148@nixpkgs.nixlore.dev> <200148.patch.bdca4eb87ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200148#discussion_r1044458776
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

Should this be `licenses.gpl3only`? And shouldn't `platforms` be set?
