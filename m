From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcengine: init at 0.19.0
Date: Wed, 26 May 2021 14:14:04 +0000
Message-ID: <124501.rc639768213@nixpkgs.nixlore.dev>
In-Reply-To: <124501.patch.c10ae3382c55@nixpkgs.nixlore.dev>
References: <124501@nixpkgs.nixlore.dev> <124501.patch.c10ae3382c55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124501#discussion_r639768213
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qcengine/default.nix b/pkgs/development/python-modules/qcengine/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0lz9r0fh31mcixdhayiwfc69cp8if9b3nkrk7gxdrb6vhbfrxhij";
> +  };
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Quantum chemistry program executor and IO standardizer (QCSchema) for quantum chemistry.";

```suggestion
    description = "Quantum chemistry program executor and IO standardizer (QCSchema) for quantum chemistry";
```
(see here: https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md)
