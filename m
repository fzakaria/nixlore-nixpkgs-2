From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plujain-ramp: init at v1.1.3
Date: Tue, 29 Dec 2020 04:35:36 +0000
Message-ID: <97140.rc549564667@nixpkgs.nixlore.dev>
In-Reply-To: <97140.patch.0e5bad71c805@nixpkgs.nixlore.dev>
References: <97140@nixpkgs.nixlore.dev> <97140.patch.0e5bad71c805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97140#discussion_r549564667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plujain-ramp/default.nix b/pkgs/applications/audio/plujain-ramp/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, pkgs  }:
> +
> +stdenv.mkDerivation rec {
> +  name = "plujain-ramp-${version}";

```suggestion
  pname = "plujain-ramp";
```
