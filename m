From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lemurs: init at 0.3.1
Date: Wed, 02 Aug 2023 07:50:57 +0000
Message-ID: <246287.rc1281530741@nixpkgs.nixlore.dev>
In-Reply-To: <246287.rc1278922268@nixpkgs.nixlore.dev>
References: <246287@nixpkgs.nixlore.dev> <246287.rc1278922268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246287#discussion_r1281530741
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lemurs/default.nix b/pkgs/applications/display-managers/lemurs/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "lemurs";
> +  version = "0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "coastalwhite";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-6mNSLEWafw8yDGnemOhEiK8FTrBC+6+PuhlbOXTGmN0=";

This is not fixed.
