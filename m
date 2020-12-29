From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bee: init at 0.1.0
Date: Tue, 29 Dec 2020 02:56:50 +0000
Message-ID: <91825.rc549550097@nixpkgs.nixlore.dev>
In-Reply-To: <91825.patch.497e07e9a326@nixpkgs.nixlore.dev>
References: <91825@nixpkgs.nixlore.dev> <91825.patch.497e07e9a326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91825#discussion_r549550097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/default.nix b/pkgs/applications/networking/bee/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  vendorSha256 = "1a9fmf5c3asvylcb0ixlwb6jk2z5hzdaa6yffg1pjvq9rx92jbjy";
> +
> +  src = fetchFromGitHub {
> +    owner = "ethersphere";
> +    repo = "bee";
> +    rev = "v${version}";
> +    sha256 = "1iwwhs2zm8ml484sc0d7smmmp1x893zjafr1mnaswl8pxg0lnm2l";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "ethersphere";
    repo = "bee";
    rev = "v${version}";
    sha256 = "1iwwhs2zm8ml484sc0d7smmmp1x893zjafr1mnaswl8pxg0lnm2l";
  };

  vendorSha256 = "1a9fmf5c3asvylcb0ixlwb6jk2z5hzdaa6yffg1pjvq9rx92jbjy";

  subPackages = [ "cmd/bee" ];  
```
