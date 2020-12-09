From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.colorize_nicks: init at 27
Date: Wed, 09 Dec 2020 17:36:45 +0000
Message-ID: <105633.rc539509337@nixpkgs.nixlore.dev>
In-Reply-To: <105633.patch.87ee41b762bf@nixpkgs.nixlore.dev>
References: <105633@nixpkgs.nixlore.dev> <105633.patch.87ee41b762bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105633#discussion_r539509337
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix b/pkgs/applications/networking/irc/weechat/scripts/colorize_nicks/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  passthru = {
> +    scripts = [ "colorize_nicks.py" ];
> +  };
> +
> +  meta = with lib; {
> +    inherit (weechat.meta) platforms;
> +    description = "Use the weechat nick colors in the chat area";
> +    licenses = licenses.gpl2Plus;

```suggestion
    license = licenses.gpl2Plus;
```
