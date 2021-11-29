From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add xfce team
Date: Mon, 29 Nov 2021 19:18:25 +0000
Message-ID: <147797.rc758664246@nixpkgs.nixlore.dev>
In-Reply-To: <147797.patch.24a48156934f@nixpkgs.nixlore.dev>
References: <147797@nixpkgs.nixlore.dev> <147797.patch.24a48156934f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147797#discussion_r758664246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-verve-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-verve-plugin/default.nix
> @@ -20,6 +20,5 @@ mkXfceDerivation {
>  
>    meta = with lib; {
>      description = "A command-line plugin";

```suggestion
    description = "A command-line plugin";
    maintainers = with maintainers; [ ] ++ teams.xfce.members;
```
