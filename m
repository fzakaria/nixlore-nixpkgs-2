From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Mon, 09 Nov 2020 11:45:56 +0000
Message-ID: <98541.rc519748065@nixpkgs.nixlore.dev>
In-Reply-To: <98541.rc519747038@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev> <98541.rc519747038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#discussion_r519748065
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/darwin-stubs/default.nix b/pkgs/os-specific/darwin/darwin-stubs/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "darwin-stubs";
> +  version = "10.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "thefloweringash";
> +    repo = "darwin-stubs";

I would definitely like to do this. I included it in the "Prerequisites" section, which isn't quite panning out as I expected.
