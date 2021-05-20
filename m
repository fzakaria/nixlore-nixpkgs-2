From: "fitzgibbon" <fitzgibbon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-inform7: init at unstable-2021-04-06
Date: Thu, 20 May 2021 14:49:16 +0000
Message-ID: <122642.rc636178677@nixpkgs.nixlore.dev>
In-Reply-To: <122642.rc631404330@nixpkgs.nixlore.dev>
References: <122642@nixpkgs.nixlore.dev> <122642.rc631404330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122642#discussion_r636178677
X-GitHub-Login: fitzgibbon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-inform7/default.nix b/pkgs/applications/editors/gnome-inform7/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    patchShebangs src/generate-resource-xml.sh
> +  '';
> +
> +  meta = with lib; {
> +    description = "Inform 7 for the Gnome platform";
> +    longDescription = ''
> +      This version of Inform 7 for the Gnome platform was created by Philip Chimento, based on a design by Graham Nelson and Andrew Hunter.
> +      '';

Fixed -- is there a tool you're using to format the Nix source here? I used nixfmt but it seems to disagree on the whitespace.
