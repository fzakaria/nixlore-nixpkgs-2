From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rofimoji: init at 4.3.0, wtype: init at 2020-09-14
Date: Sun, 27 Sep 2020 22:05:02 +0000
Message-ID: <98972.rc495621613@nixpkgs.nixlore.dev>
In-Reply-To: <98972.rc495621153@nixpkgs.nixlore.dev>
References: <98972@nixpkgs.nixlore.dev> <98972.rc495621153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98972#discussion_r495621613
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofimoji/default.nix b/pkgs/applications/misc/rofimoji/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  # The 'extractors' sub-module is used for development
> +  # and has additional dependencies.
> +  preConfigurePhases = [ "postUnpack" ];
> +  postUnpack = ''
> +    rm -rf extractors
> +  '';
> +

Good catch! Fixed.
