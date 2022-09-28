From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeze: init at 1.1
Date: Wed, 28 Sep 2022 22:27:43 +0000
Message-ID: <193295.rc982911059@nixpkgs.nixlore.dev>
In-Reply-To: <193295.patch.7ea673c3b0f0@nixpkgs.nixlore.dev>
References: <193295@nixpkgs.nixlore.dev> <193295.patch.7ea673c3b0f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193295#discussion_r982911059
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/freeze/default.nix b/pkgs/tools/security/freeze/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "optiv";
> +    repo = "Freeze";
> +    rev = "v${version}";
> +    hash = "sha256-ySwd7xs9JdJuBvqKC4jI/qA6qVHbYPPUEG7k6joSkRk=";
> +  };
> +
> +  vendorSha256 = "sha256-R8kdFweMhAUjJ8zJ7HdF5+/vllbNmARdhU4hOw4etZo=";

```suggestion
  vendorHash = "sha256-R8kdFweMhAUjJ8zJ7HdF5+/vllbNmARdhU4hOw4etZo=";
```
