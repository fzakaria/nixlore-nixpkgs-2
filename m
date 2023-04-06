From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kickoff: init at v0.7.0
Date: Thu, 06 Apr 2023 02:51:23 +0000
Message-ID: <223553.rc1159232364@nixpkgs.nixlore.dev>
In-Reply-To: <223553.patch.f674237d9fea@nixpkgs.nixlore.dev>
References: <223553@nixpkgs.nixlore.dev> <223553.patch.f674237d9fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223553#discussion_r1159232364
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kickoff/default.nix b/pkgs/applications/misc/kickoff/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "kickoff";
> +  version = "v0.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "j0ru";
> +    repo = pname;
> +    rev = version;

```suggestion
    rev = "v${version}";
```
