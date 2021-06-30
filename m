From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.weechat-go: init at 2.7
Date: Wed, 30 Jun 2021 02:16:57 +0000
Message-ID: <128689.rc661081256@nixpkgs.nixlore.dev>
In-Reply-To: <128689.rc661070837@nixpkgs.nixlore.dev>
References: <128689@nixpkgs.nixlore.dev> <128689.rc661070837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128689#discussion_r661081256
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-go/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-go/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  installPhase = ''
> +    install -D $src $out/share/go.py
> +  '';
> +
> +  meta = with lib; {
> +    inherit (weechat.meta) platforms;
> +    description = "go.py is a weechat script to quickly jump to different buffers";
> +    license = licenses.gpl3;

good catch! It's gpl3plus, updated the commit to take that into account
