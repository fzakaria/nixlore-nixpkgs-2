From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.multiline: init at 0.6.3
Date: Sun, 14 Feb 2021 09:56:02 +0000
Message-ID: <111914.rc575783539@nixpkgs.nixlore.dev>
In-Reply-To: <111914.rc570275207@nixpkgs.nixlore.dev>
References: <111914@nixpkgs.nixlore.dev> <111914.rc570275207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111914#discussion_r575783539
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

I have updated the license to `gpl3Plus` as this is the license used by WeeChat, as one can see in the [copyright file](https://github.com/weechat/weechat/blob/v3.0.1/debian-stable/copyright) or in the [file headers](https://github.com/weechat/weechat/blob/v3.0.1/src/core/weechat.h). I will create another Pull Request to specify WeeChat's license.
