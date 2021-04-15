From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nx2elf: init at unstable-2020-05-26
Date: Thu, 15 Apr 2021 01:43:40 +0000
Message-ID: <119493.rc613700487@nixpkgs.nixlore.dev>
In-Reply-To: <119493.patch.786cf4683bb7@nixpkgs.nixlore.dev>
References: <119493@nixpkgs.nixlore.dev> <119493.patch.786cf4683bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119493#discussion_r613700487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/nx2elf/default.nix b/pkgs/tools/compression/nx2elf/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "nx2elf";
> +    rev = "7212e82a77b84fcc18ef2d050970350dbf63649b";
> +    sha256 = "1j4k5s86c6ixa3wdqh4cfm31fxabwn6jcjc6pippx8mii98ac806";
> +  };
> +
> +  buildInputs = [ lz4 ];
> +
> +  preBuild = ''

```suggestion
  postPatch = ''
```
