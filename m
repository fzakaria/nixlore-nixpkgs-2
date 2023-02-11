From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-your-shell: init at 1.0.1
Date: Sat, 11 Feb 2023 17:00:09 +0000
Message-ID: <215733.rc1103663750@nixpkgs.nixlore.dev>
In-Reply-To: <215733.patch.10cf86b6351a@nixpkgs.nixlore.dev>
References: <215733@nixpkgs.nixlore.dev> <215733.patch.10cf86b6351a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215733#discussion_r1103663750
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nix-your-shell/default.nix b/pkgs/shells/nix-your-shell/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "nix-your-shell";
> +  version = "v1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "MercuryTechnologies";
> +    repo = pname;
> +    rev = version;

```suggestion
    rev = "v${version}";
```
