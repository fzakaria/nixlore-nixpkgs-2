From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colobot: init at 0.1.12-alpha
Date: Sat, 28 Nov 2020 19:14:54 +0000
Message-ID: <103077.rc532095895@nixpkgs.nixlore.dev>
In-Reply-To: <103077.patch.80bff15d7b9b@nixpkgs.nixlore.dev>
References: <103077@nixpkgs.nixlore.dev> <103077.patch.80bff15d7b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103077#discussion_r532095895
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/colobot/default.nix b/pkgs/games/colobot/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  colobot-data = callPackage ./data.nix {};
> +in
> +stdenv.mkDerivation rec {
> +  pname = "colobot";
> +  version = "0.1.12-alpha";
> +
> +  # Mayb require an update tp package colobot-data as well
> +  # in file data.nix next to this one

So I'd remove these and rewrite it upwards.

```suggestion
```
