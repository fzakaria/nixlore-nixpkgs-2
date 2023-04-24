From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] savvycan: init at v208
Date: Mon, 24 Apr 2023 06:46:34 +0000
Message-ID: <226008.rc1174850521@nixpkgs.nixlore.dev>
In-Reply-To: <226008.patch.feb891893453@nixpkgs.nixlore.dev>
References: <226008@nixpkgs.nixlore.dev> <226008.patch.feb891893453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226008#discussion_r1174850521
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/savvycan/default.nix b/pkgs/applications/networking/sniffers/savvycan/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pname = "savvycan";
> +  version = "208";
> +
> +  src = fetchFromGitHub {
> +    owner = "collin80";
> +    repo = "SavvyCAN";
> +    rev = "V${version}";
> +    sha256 = "sha256-agvCl8c7LqGyIKe0K3PdzuBUqTJZtUr434134olbUMw=";

You're using a SRI hash, so:

```suggestion
    hash = "sha256-agvCl8c7LqGyIKe0K3PdzuBUqTJZtUr434134olbUMw=";
```
