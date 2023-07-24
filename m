From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackass: init at v0.2.3
Date: Mon, 24 Jul 2023 19:28:39 +0000
Message-ID: <241989.rc1272665381@nixpkgs.nixlore.dev>
In-Reply-To: <241989.r1544121190@nixpkgs.nixlore.dev>
References: <241989@nixpkgs.nixlore.dev> <241989.r1544121190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241989#discussion_r1272665381
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jackass/default.nix b/pkgs/applications/audio/jackass/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pname = "jackass";
> +  version = "1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "falkTX";
> +    repo = "JackAss";
> +    rev = "v${version}";
> +    sha256 = "sha256-6mqG4H6iGvDbGnmMeP/vcvSnvUGClZUl06XpKovt50E=";

```suggestion
    hash = "sha256-6mqG4H6iGvDbGnmMeP/vcvSnvUGClZUl06XpKovt50E=";
```
