From: "fitzgibbon" <fitzgibbon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-inform7: init at unstable-2021-04-06
Date: Wed, 12 May 2021 15:38:48 +0000
Message-ID: <122642.rc631157657@nixpkgs.nixlore.dev>
In-Reply-To: <122642.rc630813405@nixpkgs.nixlore.dev>
References: <122642@nixpkgs.nixlore.dev> <122642.rc630813405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122642#discussion_r631157657
X-GitHub-Login: fitzgibbon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-inform7/default.nix b/pkgs/applications/editors/gnome-inform7/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Inform 7 for the Gnome platform";
> +    longDescription =
> +      "This version of Inform 7 for the Gnome platform was created by Philip Chimento, based on a design by Graham Nelson and Andrew Hunter.";
> +    homepage = "https://github.com/ptomato/gnome-inform7";
> +    license = licenses.gpl3;

I couldn't find any reference to newer versions in the software itself so have flagged this as gpl3Only.
