From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-sh: init at unstable-2022-05-19
Date: Wed, 15 Jun 2022 07:06:00 +0000
Message-ID: <177673.rc897609822@nixpkgs.nixlore.dev>
In-Reply-To: <177673.rc897352371@nixpkgs.nixlore.dev>
References: <177673@nixpkgs.nixlore.dev> <177673.rc897352371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177673#discussion_r897609822
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/discord-sh/default.nix b/pkgs/tools/networking/discord-sh/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "discord.sh";
> +    rev = "6aaea548f88eb48b7adeef824fbddac1c4749447";
> +    sha256 = "sha256-RoPhn/Ot4ID1nEbZEz1bd2iq8g7mU2e7kwNRvZOD/pc=";
> +  };
> +
> +  # The Makefile supplied by upstream wants to contact the internet, but
> +  # mkDerivation wants to use it in the buildPhase by default. so we disable the
> +  # buildPhase to ignore the makeFile.

I have shortened it to something that still specifies that we are disabling the buildPhase, whilst including your comment.
