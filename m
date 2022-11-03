From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.8.0
Date: Thu, 03 Nov 2022 18:26:13 +0000
Message-ID: <199379.rc1013265984@nixpkgs.nixlore.dev>
In-Reply-To: <199379.patch.343da95e520d@nixpkgs.nixlore.dev>
References: <199379@nixpkgs.nixlore.dev> <199379.patch.343da95e520d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199379#discussion_r1013265984
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix b/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  # Doesn't correctly checkout commit, breaks build
> +  # src = fetchFromGitHub {
> +  #   owner = "maltejur";
> +  #   repo = pname;
> +  #   rev = "9faabe1f3e3811f685f96096d9216a02e9ae929e";
> +  #   sha256 = "91KEqAtahYknAuBjDS1w71kNZ0bPe9PmKY+CC+MjOf4=";
> +  #   deepClone = true;

The problem was me mixing up `deepClone` and `fetchSubmodules`.
