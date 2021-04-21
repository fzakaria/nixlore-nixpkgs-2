From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: don't make supported tools a requirement
Date: Wed, 21 Apr 2021 15:54:51 +0000
Message-ID: <119816.rc617677658@nixpkgs.nixlore.dev>
In-Reply-To: <119816.rc615429731@nixpkgs.nixlore.dev>
References: <119816@nixpkgs.nixlore.dev> <119816.rc615429731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119816#discussion_r617677658
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nnn/default.nix b/pkgs/applications/misc/nnn/default.nix
> @@ -1,48 +1,100 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "jarun";
> -    repo = pname;
> -    rev = "v${version}";
> -    sha256 = "0cbxgss9j0bvsp3czjx1kpm9id7c5xxmjfnvjyk3pfd69ygif2kl";
> -  };
> +  extraBinPath = lib.makeBinPath ([
> +    archivemount

No longer relevant.
