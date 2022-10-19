From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bossa-arduino: init at 1.9.1-arduino2
Date: Wed, 19 Oct 2022 21:29:32 +0000
Message-ID: <186759.rc999950589@nixpkgs.nixlore.dev>
In-Reply-To: <186759.patch.4eb9655f71b5@nixpkgs.nixlore.dev>
References: <186759@nixpkgs.nixlore.dev> <186759.patch.4eb9655f71b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186759#discussion_r999950589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/bossa/arduino.nix b/pkgs/development/embedded/bossa/arduino.nix
> @@ -0,0 +1,12 @@
> +{ bossa, git, fetchFromGitHub }:
> +
> +bossa.overrideAttrs (attrs: rec {
> +  version = "1.9.1-arduino2";

```suggestion
  pname = "bossa-arduino";
  version = "1.9.1-arduino2";

```
