From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-template-generator: init at 4.8.1
Date: Sat, 03 Dec 2022 08:10:07 +0000
Message-ID: <156712.rc1038747588@nixpkgs.nixlore.dev>
In-Reply-To: <156712.patch.3e07992f322c@nixpkgs.nixlore.dev>
References: <156712@nixpkgs.nixlore.dev> <156712.patch.3e07992f322c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156712#discussion_r1038747588
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/online-judge-template-generator/default.nix b/pkgs/tools/misc/online-judge-template-generator/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "online-judge-template-generator";
> +  version = "4.8.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "online-judge-tools";
> +    repo = "template-generator";
> +    rev = "v${version}";
> +    sha256 = "sha256-cS1ED1a92fEFqy6ht8UFjxocWIm35IA/VuaPSLsdlqg=";

nit
```suggestion
    hash = "sha256-cS1ED1a92fEFqy6ht8UFjxocWIm35IA/VuaPSLsdlqg=";
```
