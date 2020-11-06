From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexamp: 3.2.0 -> 3.3.1
Date: Fri, 06 Nov 2020 16:15:26 +0000
Message-ID: <102972.rc518854919@nixpkgs.nixlore.dev>
In-Reply-To: <102972.rc518470469@nixpkgs.nixlore.dev>
References: <102972@nixpkgs.nixlore.dev> <102972.rc518470469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102972#discussion_r518854919
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
> @@ -2,13 +2,13 @@
>  
>  let
>    pname = "plexamp";
> -  version = "3.2.0";
> +  version = "3.3.1";
>    name = "${pname}-${version}";

Ah but it is used in the `installPhase` when linking  the binary.

Is there a way to access the generated version?
