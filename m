From: "JakeStanger" <JakeStanger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: init at 0.13.0
Date: Wed, 05 Jul 2023 12:43:06 +0000
Message-ID: <241277.rc1253052804@nixpkgs.nixlore.dev>
In-Reply-To: <241277.rc1253018014@nixpkgs.nixlore.dev>
References: <241277@nixpkgs.nixlore.dev> <241277.rc1253018014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241277#discussion_r1253052804
X-GitHub-Login: JakeStanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ironbar/default.nix b/pkgs/applications/misc/ironbar/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "ironbar";
> +  version = "0.12.1-unstable-2023-07-04";
> +
> +  src = fetchFromGitHub {
> +    owner = "JakeStanger";
> +    repo = "ironbar";
> +    rev = "f8d8c063008340922b20aa665d8f893ab63e82d7";

There are a couple of nix-specific fixes since the last release, so it'd make sense to stick with a recent commit imo. I aim to have a new release out that will incorporate them in a couple of weeks, so it could be changed to a stable version then.
