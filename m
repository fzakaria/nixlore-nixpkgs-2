From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkminer: init at 2.8
Date: Wed, 14 Jun 2023 12:51:43 +0000
Message-ID: <237680.rc1229571142@nixpkgs.nixlore.dev>
In-Reply-To: <237680.rc1229562840@nixpkgs.nixlore.dev>
References: <237680@nixpkgs.nixlore.dev> <237680.rc1229562840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237680#discussion_r1229571142
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/networkminer/default.nix b/pkgs/tools/security/networkminer/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    url = "https://archive.org/download/networkminer-${builtins.replaceStrings ["."] ["-"] version}/NetworkMiner_${builtins.replaceStrings ["."] ["-"] version}_source.zip";
> +    sha256 = "1n2312acq5rq0jizlcfk0crslx3wgcsd836p47nk3pnapzw0cqvv";
> +  };
> +
> +  nativeBuildInputs = [ unzip dos2unix msbuild ];
> +
> +  patches = [
> +    # Store application data in XDG_DATA_DIRS instead of trying to write to nix store

The upstream project does not appear to accept contributions...
