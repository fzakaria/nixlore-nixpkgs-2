From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] febio-studio: init at 1.6.1
Date: Mon, 14 Feb 2022 19:20:25 +0000
Message-ID: <159212.rc806165293@nixpkgs.nixlore.dev>
In-Reply-To: <159212.patch.4e60a4823b67@nixpkgs.nixlore.dev>
References: <159212@nixpkgs.nixlore.dev> <159212.patch.4e60a4823b67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159212#discussion_r806165293
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/febio-studio/default.nix b/pkgs/applications/science/biology/febio-studio/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "FEBioStudio";
> +  version = "1.6.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "febiosoftware";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256:0r6pg49i0q9idp7pjymj7mlxd63qjvmfvg0l7fmx87y1yd2hfw4h";

```suggestion
    sha256 = "0r6pg49i0q9idp7pjymj7mlxd63qjvmfvg0l7fmx87y1yd2hfw4h";
```
