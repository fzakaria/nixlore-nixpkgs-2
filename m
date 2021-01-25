From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Mon, 25 Jan 2021 14:59:59 +0000
Message-ID: <109393.rc563788980@nixpkgs.nixlore.dev>
In-Reply-To: <109393.patch.3f144583c923@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.patch.3f144583c923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r563788980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/bee-clef.nix b/pkgs/applications/networking/bee/bee-clef.nix
> @@ -0,0 +1,66 @@
> [...]
> +  pname = versionSpec.name;
> +  version = versionSpec.version;
> +
> +  src = fetchFromGitHub {
> +    owner = "ethersphere";
> +    repo = "bee-clef";
> +    rev = versionSpec.rev;
> +    sha256 = versionSpec.sha256;

```suggestion
    inherit (versionSpec) rev sha256;
```
