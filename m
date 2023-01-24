From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Espressobin firmware
Date: Tue, 24 Jan 2023 01:25:52 +0000
Message-ID: <211673.rc1084741096@nixpkgs.nixlore.dev>
In-Reply-To: <211673.patch.76d2d7953fc4@nixpkgs.nixlore.dev>
References: <211673@nixpkgs.nixlore.dev> <211673.patch.76d2d7953fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211673#discussion_r1084741096
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/mox-boot-builder/default.nix b/pkgs/misc/mox-boot-builder/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchgit {
> +    url = "https://gitlab.nic.cz/turris/mox-boot-builder.git";
> +    rev = "0290b2cd9e14041ef7bcd267840f30d6c0a92ceb";
> +    hash = "sha256-ZlbgJj/KgiDcF7Jl+wdNJi7iSivBIGF0W1qbrcIWBvk=";
> +    fetchSubmodules = false;
> +  };
> +
> +  installDir = "$out";

```suggestion
```

(See following comment)
