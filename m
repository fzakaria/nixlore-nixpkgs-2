From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Fri, 07 Jan 2022 21:54:14 +0000
Message-ID: <153896.rc780550538@nixpkgs.nixlore.dev>
In-Reply-To: <153896.patch.a27bb7859ab5@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.patch.a27bb7859ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r780550538
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyquaternion/default.nix b/pkgs/development/python-modules/pyquaternion/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  patchPhase = ''
> +    echo "${version}" > VERSION.txt
> +  '';
> +
> +  propagatedBuildInputs = [ numpy nose ];
> +
> +  meta = with lib; {
> +    description = "A fully featured, pythonic library for representing and using quaternions.";

```suggestion
    description = "Library for representing and using quaternions";
```

see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
