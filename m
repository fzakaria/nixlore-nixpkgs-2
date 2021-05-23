From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exploitdb: init at 2021-05-22
Date: Sun, 23 May 2021 22:54:12 +0000
Message-ID: <124209.rc637612377@nixpkgs.nixlore.dev>
In-Reply-To: <124209.patch.0d2a8033a953@nixpkgs.nixlore.dev>
References: <124209@nixpkgs.nixlore.dev> <124209.patch.0d2a8033a953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124209#discussion_r637612377
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/exploitdb/default.nix b/pkgs/tools/security/exploitdb/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "2021-05-22";
> +  src = fetchFromGitHub {
> +    owner = "offensive-security";
> +    repo = name;
> +    rev = version;
> +    sha256 = "sha256-cpzAdRAtF47j92u8GHyu6V1ycqtNld+9saCqoboAu+o=";
> +  };
> +  installPhase = ''

```suggestion
  };

  installPhase = ''
```
