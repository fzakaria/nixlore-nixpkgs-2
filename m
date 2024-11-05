From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Tue, 05 Nov 2024 20:36:54 +0000
Message-ID: <237540.rc1829970558@nixpkgs.nixlore.dev>
In-Reply-To: <237540.r2416641702@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev> <237540.r2416641702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1829970558
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix b/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  version = "4.8.1";
> +
> +  dirname = "prism-model-checker${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "prismmodelchecker";
> +    repo = "prism";
> +    rev = "v4.8.1";

```suggestion
    rev = "v${version}";
```
