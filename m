From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-repo-manager: init at 0.7.16
Date: Sat, 15 Feb 2025 09:32:14 +0000
Message-ID: <220927.rc1957076530@nixpkgs.nixlore.dev>
In-Reply-To: <220927.patch.24f803b0462d@nixpkgs.nixlore.dev>
References: <220927@nixpkgs.nixlore.dev> <220927.patch.24f803b0462d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220927#discussion_r1957076530
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-repo-manager/package.nix b/pkgs/by-name/gi/git-repo-manager/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "hakoerber";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-v8fgTrvgaYQzVDoxfREdkCR/1Kjv4f4mKlCLxXOjkHk=";
> +  };
> +
> +  cargoSha256 = "sha256-APq8qq9B+GOyFiA0uquSB+e8SL1sgxVn6+ZOW2gnZHE=";

```suggestion
  useFetchCargoVendor = true;
  cargoHash = "";
```
Evaluation failed since cargoSha256 is deprecated
