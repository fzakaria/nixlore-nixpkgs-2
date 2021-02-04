From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.multiline: init at 0.6.3
Date: Thu, 04 Feb 2021 14:50:21 +0000
Message-ID: <111914.rc570283679@nixpkgs.nixlore.dev>
In-Reply-To: <111914.rc570275207@nixpkgs.nixlore.dev>
References: <111914@nixpkgs.nixlore.dev> <111914.rc570275207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111914#discussion_r570283679
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix b/pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  passthru.scripts = [ "multiline.pl" ];
> +
> +  installPhase = "install -D multiline.pl $out/share/multiline.pl";
> +
> +  meta = with lib; {
> +    description = "Multi-line edit box";
> +    license = licenses.gpl3;

I cannot tell, it just says _GPL3_.

https://github.com/weechat/scripts/blob/master/perl/multiline.pl#L127
