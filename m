From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add timetagger
Date: Mon, 20 Dec 2021 20:53:32 +0000
Message-ID: <151364.rc772661697@nixpkgs.nixlore.dev>
In-Reply-To: <151364.patch.1f10b0434f96@nixpkgs.nixlore.dev>
References: <151364@nixpkgs.nixlore.dev> <151364.patch.1f10b0434f96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151364#discussion_r772661697
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/timetagger.nix b/nixos/modules/services/web-apps/timetagger.nix
> @@ -0,0 +1,78 @@
> [...]
> +        type = types.int;
> +
> +        example = 8080;
> +        default = 8080;
> +      };
> +
> +      package = mkOption {
> +        description = ''

Make sure you mention that `bindAddr` and `port` are ignored entirely if someone customizes this option... which makes me think this should be handled differently :thinking:
