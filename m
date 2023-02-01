From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pianotrans: init at 1.0
Date: Wed, 01 Feb 2023 00:59:32 +0000
Message-ID: <163568.rc1092642905@nixpkgs.nixlore.dev>
In-Reply-To: <163568.patch.e2fa5eea4540@nixpkgs.nixlore.dev>
References: <163568@nixpkgs.nixlore.dev> <163568.patch.e2fa5eea4540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163568#discussion_r1092642905
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pianotrans/default.nix b/pkgs/applications/audio/pianotrans/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "pianotrans";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "azuwis";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-6Otup1Yat1dBZdSoR4lDfpytUQ2RbDXC6ieo835Nw+U=";

```suggestion
    hash = "sha256-6Otup1Yat1dBZdSoR4lDfpytUQ2RbDXC6ieo835Nw+U=";
```
