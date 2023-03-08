From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enumerepo: init at 1.0.0
Date: Wed, 08 Mar 2023 23:04:56 +0000
Message-ID: <220224.rc1130173841@nixpkgs.nixlore.dev>
In-Reply-To: <220224.patch.2761bf7ec0fb@nixpkgs.nixlore.dev>
References: <220224@nixpkgs.nixlore.dev> <220224.patch.2761bf7ec0fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220224#discussion_r1130173841
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enumerepo/default.nix b/pkgs/tools/security/enumerepo/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "trickest";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-PWWx6b+fttxKxMtuHAYPTeEsta0E6+IQ1DSKO6c7Jdc=";
> +  };
> +
> +  vendorHash = "sha256-Dt3QS1Rm/20Yitgg4zbBcWQXV8mTlpNbzc/k4DaTuQc=";
> +

```suggestion

  ldflags = [
    "-s"
    "-w"
  ];
 
```
