From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows10-icons: init at 1.0
Date: Sun, 12 Nov 2023 14:26:20 +0000
Message-ID: <237972.rc1390422401@nixpkgs.nixlore.dev>
In-Reply-To: <237972.patch.2a3cdc36ef6f@nixpkgs.nixlore.dev>
References: <237972@nixpkgs.nixlore.dev> <237972.patch.2a3cdc36ef6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237972#discussion_r1390422401
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windows10-icons/package.nix b/pkgs/by-name/wi/windows10-icons/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "B00merang-Artwork";
> +    repo = "Windows-10";
> +    rev = "${finalAttrs.version}";
> +    hash = "sha256-Yz6a7FcgPfzz4w8cKp8oq7/usIBUUZV7qhVmDewmzrI=";
> +  };
> +

```suggestion

  dontConfigure = true;
  dontBuild = true;

```
