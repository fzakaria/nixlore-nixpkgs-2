From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waycorner: init at 0.2.1
Date: Sun, 04 Jun 2023 07:55:27 +0000
Message-ID: <235893.rc1216357589@nixpkgs.nixlore.dev>
In-Reply-To: <235893.patch.5dfcee77945a@nixpkgs.nixlore.dev>
References: <235893@nixpkgs.nixlore.dev> <235893.patch.5dfcee77945a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235893#discussion_r1216357589
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waycorner/default.nix b/pkgs/applications/misc/waycorner/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  version = "0.2.1";
> +  src = fetchFromGitHub {
> +    owner = "AndreasBackx";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-xvmvtn6dMqt8kUwvn5d5Nl1V84kz1eWa9BSIN/ONkSQ=";
> +  };
> +  cargoSha256 = "sha256-Dl+GhJywWhaC4QMS70klazPsFipGVRW+6jrXH2XsEAI=";

```suggestion
  cargoHash = "sha256-Dl+GhJywWhaC4QMS70klazPsFipGVRW+6jrXH2XsEAI=";
```
