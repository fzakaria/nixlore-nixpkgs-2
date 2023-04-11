From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kickoff: init at v0.7.0
Date: Tue, 11 Apr 2023 13:42:21 +0000
Message-ID: <223553.rc1162839897@nixpkgs.nixlore.dev>
In-Reply-To: <223553.patch.f674237d9fea@nixpkgs.nixlore.dev>
References: <223553@nixpkgs.nixlore.dev> <223553.patch.f674237d9fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223553#discussion_r1162839897
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kickoff/default.nix b/pkgs/applications/misc/kickoff/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "j0ru";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-AolJXFolMEwoK3AtC93naphZetytzRl1yI10SP9Rnzo=";
> +  };
> +
> +  cargoSha256 = "sha256-Twg2C29OwXfCK/rYXnyjbhmCClnsFHz8le9h4AmzXfA=";

```suggestion
  cargoHash = "sha256-Twg2C29OwXfCK/rYXnyjbhmCClnsFHz8le9h4AmzXfA=";
```
