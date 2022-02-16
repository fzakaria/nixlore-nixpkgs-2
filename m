From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bingo: init at 0.5.2
Date: Wed, 16 Feb 2022 11:38:57 +0000
Message-ID: <160180.rc807843574@nixpkgs.nixlore.dev>
In-Reply-To: <160180.patch.aa5baf4dc304@nixpkgs.nixlore.dev>
References: <160180@nixpkgs.nixlore.dev> <160180.patch.aa5baf4dc304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160180#discussion_r807843574
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bingo/default.nix b/pkgs/development/tools/bingo/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    sha256 = "sha256-4D8YaA/AH1gIp5iwD7WEAdBl73sqwHpfOe7bnxVcRcw=";
> +  };
> +
> +  vendorSha256 = "sha256-xrz9FpwZd+FboVVTWSqGHRguGwrwE9cSFEEtulzbfDQ=";
> +
> +  patches = [
> +    # Skip e2e tests.
> +    ./e2e_test.patch

Probably easier to set `doCheck = false` than keeping a 1300 line patch around.
