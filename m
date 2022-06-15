From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-sh: init at unstable-2022-05-19
Date: Wed, 15 Jun 2022 07:06:12 +0000
Message-ID: <177673.rc897609999@nixpkgs.nixlore.dev>
In-Reply-To: <177673.rc897351555@nixpkgs.nixlore.dev>
References: <177673@nixpkgs.nixlore.dev> <177673.rc897351555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177673#discussion_r897609999
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/discord-sh/default.nix b/pkgs/tools/networking/discord-sh/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  runtimeInputs = [
> +    curl
> +    jq
> +    coreutils
> +  ];

I've inlined them.
