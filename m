From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budgie.budgie-screensaver: init at 5.1.0
Date: Tue, 10 Jan 2023 03:37:51 +0000
Message-ID: <209984.rc1065305465@nixpkgs.nixlore.dev>
In-Reply-To: <209984.patch.c338d978c55e@nixpkgs.nixlore.dev>
References: <209984@nixpkgs.nixlore.dev> <209984.patch.c338d978c55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209984#discussion_r1065305465
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/budgie/budgie-screensaver/default.nix b/pkgs/desktops/budgie/budgie-screensaver/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +      Budgie Screensaver is a fork of gnome-screensaver intended for use with
> +      Budgie Desktop and is similar in purpose to other screensavers such as
> +      MATE Screensaver. This repository and its respective software should
> +      largely be considered as being in "maintenance mode", only updating to
> +      resolve FTBFS issues or reflect changes in the GNOME Stack.
> +    '';
> +    homepage = "https://blog.buddiesofbudgie.org/";
> +    downloadPage = "https://github.com/BuddiesOfBudgie/budgie-screensaver/releases";

This is likely more commonly used per https://repology.org/project/budgie-screensaver/information

```suggestion
    homepage = "https://github.com/BuddiesOfBudgie/budgie-screensaver";
```
