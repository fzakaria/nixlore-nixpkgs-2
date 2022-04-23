From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove ktosiek from the maintainers list
Date: Sat, 23 Apr 2022 14:05:54 +0000
Message-ID: <169948.rc856895851@nixpkgs.nixlore.dev>
In-Reply-To: <169948.patch.1976ab0a528e@nixpkgs.nixlore.dev>
References: <169948@nixpkgs.nixlore.dev> <169948.patch.1976ab0a528e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169948#discussion_r856895851
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/d-feet/default.nix b/pkgs/development/tools/misc/d-feet/default.nix
> @@ -89,6 +89,5 @@ python3.pkgs.buildPythonApplication rec {
>      homepage = "https://wiki.gnome.org/Apps/DFeet";
>      platforms = platforms.linux;
>      license = licenses.gpl2;

```suggestion
    license = licenses.gpl2;
    maintainers = teams.gnome.members;
```

I can maintain this.
