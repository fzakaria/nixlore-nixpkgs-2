From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slsa-verifier: init at 2.0.1
Date: Tue, 14 Mar 2023 10:03:53 +0000
Message-ID: <220670.rc1135294823@nixpkgs.nixlore.dev>
In-Reply-To: <220670.patch.b8dc60372462@nixpkgs.nixlore.dev>
References: <220670@nixpkgs.nixlore.dev> <220670.patch.b8dc60372462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220670#discussion_r1135294823
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/slsa-verifier/default.nix b/pkgs/tools/security/slsa-verifier/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "slsa-framework";
> +    repo = "slsa-verifier";
> +    rev = "v${version}";
> +    sha256 = "sha256-Gef8TQSd6bTWIzFOQ9xjqB49We7IKBu9p/Lb426nNbc=";
> +  };
> +
> +  vendorSha256 = "sha256-1syIEjvqYHCiOLf8Fc2vghFKfN6ADM05By11jGNZODs=";

```suggestion
    hash = "sha256-Gef8TQSd6bTWIzFOQ9xjqB49We7IKBu9p/Lb426nNbc=";
  };

  vendorHash = "sha256-1syIEjvqYHCiOLf8Fc2vghFKfN6ADM05By11jGNZODs=";
```
