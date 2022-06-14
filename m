From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-sh: init at unstable-2022-05-19
Date: Tue, 14 Jun 2022 21:51:14 +0000
Message-ID: <177673.rc897351555@nixpkgs.nixlore.dev>
In-Reply-To: <177673.patch.b96b41d2a818@nixpkgs.nixlore.dev>
References: <177673@nixpkgs.nixlore.dev> <177673.patch.b96b41d2a818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177673#discussion_r897351555
X-GitHub-Login: SuperSandro2000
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

This could be easily inlined. Also aren't coreutils part of standard PATH?
