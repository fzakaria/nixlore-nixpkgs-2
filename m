From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lemurs: init at 0.3.1
Date: Mon, 31 Jul 2023 07:59:50 +0000
Message-ID: <246287.rc1278922913@nixpkgs.nixlore.dev>
In-Reply-To: <246287.patch.bc39d2907696@nixpkgs.nixlore.dev>
References: <246287@nixpkgs.nixlore.dev> <246287.patch.bc39d2907696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246287#discussion_r1278922913
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lemurs/default.nix b/pkgs/applications/display-managers/lemurs/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-nfUBC1HSs7PcIbD7MViJFkfFAPda83XbAupNeShfwOs=";
> +
> +  # Fixes a lock issue
> +  preConfigure = "cargo update --offline";
> +
> +  buildInputs = [linux-pam];

```suggestion
  buildInputs = [
    linux-pam
  ];
```
