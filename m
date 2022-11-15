From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-keepassxc: init at 0.10.1
Date: Tue, 15 Nov 2022 22:37:28 +0000
Message-ID: <198774.rc1023325328@nixpkgs.nixlore.dev>
In-Reply-To: <198774.patch.626e0a13a326@nixpkgs.nixlore.dev>
References: <198774@nixpkgs.nixlore.dev> <198774.patch.626e0a13a326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198774#discussion_r1023325328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-credential-keepassxc/default.nix b/pkgs/applications/version-management/git-and-tools/git-credential-keepassxc/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Frederick888";
> +    repo = "git-credential-keepassxc";
> +    rev = "v${version}";
> +    hash = "sha256-zVE3RQlh0SEV4iavz40YhR+MP31oLCvG54H8gqXwL/k=";
> +  };
> +
> +  cargoHash = "sha256-H75SGbT//02I+umttnPM5BwtFkDVNxEYLf84oULEuEk=";

```suggestion
  cargoHash = "sha256-H75SGbT//02I+umttnPM5BwtFkDVNxEYLf84oULEuEk=";
  
  buildInputs = lib.optionals stdenv.isDarwin [ DiskArbitration ];
```
