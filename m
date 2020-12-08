From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whalebird: init at 4.3.1
Date: Tue, 08 Dec 2020 09:13:37 +0000
Message-ID: <101689.rc538164051@nixpkgs.nixlore.dev>
In-Reply-To: <101689.rc529840119@nixpkgs.nixlore.dev>
References: <101689@nixpkgs.nixlore.dev> <101689.rc529840119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101689#discussion_r538164051
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whalebird/default.nix b/pkgs/applications/networking/whalebird/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    icon = icon;
> +    desktopName = pname;
> +    genericName = "Whalebird fediverse client";
> +    categories = "Application";
> +  };
> +
> +in appimageTools.wrapType2 rec {
> +  name = pname;

Except this is a bad idea, because that is the name appimageTools uses for the program binary name. I'll revert this.
