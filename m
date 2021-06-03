From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Thu, 03 Jun 2021 15:55:04 +0000
Message-ID: <124435.rc644917407@nixpkgs.nixlore.dev>
In-Reply-To: <124435.patch.ebce1ba5acdc@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.patch.ebce1ba5acdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r644917407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-conduit/default.nix b/pkgs/servers/matrix-conduit/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchFromGitLab {
> +    owner = "famedly";
> +    repo = "conduit";
> +    rev = "0805f4ac2a622083992e91220e8a58711c33644e";
> +    sha256 = "1z73w5q4hayji8q5yqls1yyk7iff1anyl314smy005f5p2a7q56d";
> +  };
> +  cargoSha256 = "1qzg67ljin5g7cfjl6yc4c3sbvscwv9fy5wvdiyr1ksnn3c4v05v";

```suggestion
  };

  cargoSha256 = "1qzg67ljin5g7cfjl6yc4c3sbvscwv9fy5wvdiyr1ksnn3c4v05v";
```
