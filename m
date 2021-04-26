From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openboard: init at 1.6.1
Date: Mon, 26 Apr 2021 08:55:53 +0000
Message-ID: <120701.rc620101801@nixpkgs.nixlore.dev>
In-Reply-To: <120701.rc620090216@nixpkgs.nixlore.dev>
References: <120701@nixpkgs.nixlore.dev> <120701.rc620090216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120701#discussion_r620101801
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/openboard/default.nix b/pkgs/applications/graphics/openboard/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +  makeFlags = [ "release-install" ];
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "OpenBoard";
> +      exec = "OpenBoard %f";
> +      icon = "OpenBoard";
> +      comment = "";

Goes to show how distracted I was that I didn't see that :sweat_smile:
