From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whalebird: init at 4.3.1
Date: Thu, 29 Oct 2020 12:00:21 +0000
Message-ID: <101689.rc514204312@nixpkgs.nixlore.dev>
In-Reply-To: <101689.rc512866311@nixpkgs.nixlore.dev>
References: <101689@nixpkgs.nixlore.dev> <101689.rc512866311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101689#discussion_r514204312
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whalebird/default.nix b/pkgs/applications/networking/whalebird/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  extraInstallCommands = ''
> +    mkdir "$out/share"
> +    ln -s "${desktopItem}/share/applications" "$out/share/"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Fediverse client application.";

Fixed!
