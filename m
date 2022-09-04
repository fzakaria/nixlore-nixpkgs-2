From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seqtk: init at 1.3
Date: Sun, 04 Sep 2022 10:17:44 +0000
Message-ID: <189674.rc962287733@nixpkgs.nixlore.dev>
In-Reply-To: <189674.patch.2beb26b45be7@nixpkgs.nixlore.dev>
References: <189674@nixpkgs.nixlore.dev> <189674.patch.2beb26b45be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189674#discussion_r962287733
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/seqtk/default.nix b/pkgs/applications/science/biology/seqtk/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "seqtk";
> +  version = "1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "lh3";
> +    repo = "${pname}";

```suggestion
    repo = "seqtk";
```
