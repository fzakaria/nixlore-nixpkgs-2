From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qc: init at 0.0.4
Date: Thu, 04 May 2023 07:37:26 +0000
Message-ID: <229827.rc1184650263@nixpkgs.nixlore.dev>
In-Reply-To: <229827.patch.8a00768ffb9b@nixpkgs.nixlore.dev>
References: <229827@nixpkgs.nixlore.dev> <229827.patch.8a00768ffb9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229827#discussion_r1184650263
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qc/default.nix b/pkgs/development/tools/qc/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "qownnotes";
> +    repo = "qc";
> +    rev = "v${version}";
> +    sha256 = "sha256-6dH7pmsd7kUgwHplvCfNqoq/ucDY/UZnyVxC3VvV+fQ=";
> +  };
> +
> +  vendorSha256 = "sha256-7t5rQliLm6pMUHhtev/kNrQ7AOvmA/rR93SwNQhov6o=";

```suggestion
  vendorHash = "sha256-7t5rQliLm6pMUHhtev/kNrQ7AOvmA/rR93SwNQhov6o=";
```
