From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.pop-shell can't pick "Active Hint Color"
Date: Wed, 29 May 2024 18:44:51 +0000
Message-ID: <256889.c2138048330@nixpkgs.nixlore.dev>
In-Reply-To: <256889@nixpkgs.nixlore.dev>
References: <256889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256889#issuecomment-2138048330
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, this can be [configured](https://nix-community.github.io/home-manager/options.xhtml#opt-dconf.settings) with:

```nix
dconf.settings."org/gnome/shell/extensions/pop-shell" = {
  hint-color-rgba = "rgba(126, 186, 228, 1)";
};
```
