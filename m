From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.colorize_nicks: init at 27
Date: Wed, 02 Dec 2020 00:45:45 +0000
Message-ID: <105633.rc533819280@nixpkgs.nixlore.dev>
In-Reply-To: <105633.patch.87ee41b762bf@nixpkgs.nixlore.dev>
References: <105633@nixpkgs.nixlore.dev> <105633.patch.87ee41b762bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105633#discussion_r533819280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix b/pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  passthru = {
> +    scripts = [ "colorize_nicks.py" ];
> +  };
> +
> +  meta = with lib; {
> +    description = "Use the weechat nick colors in the chat area";
> +    licenses = licenses.gpl2Plus;

Please add platforms.
