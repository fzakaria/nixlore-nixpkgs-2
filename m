From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonvpn-cli: 2.2.6 -> 3.11.1, protonvpn-cli_2: init at 2.2.11
Date: Wed, 04 May 2022 22:08:23 +0000
Message-ID: <170726.rc865424925@nixpkgs.nixlore.dev>
In-Reply-To: <170726.patch.ac247e0885f8@nixpkgs.nixlore.dev>
References: <170726@nixpkgs.nixlore.dev> <170726.patch.ac247e0885f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170726#discussion_r865424925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-cli/2.nix b/pkgs/applications/networking/protonvpn-cli/2.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  disabled = python3Packages.pythonOlder "3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "Rafficer";
> +    repo = "linux-cli-community";
> +    # There is a tag and branch with the same name. Using commit SHA.
> +    rev = "ff12ed8186e63936d36b63ae2bf705c09f27a470";

```suggestion
    rev = "refs/tag/${version}";
```
