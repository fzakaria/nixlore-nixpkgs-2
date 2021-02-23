From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fiblary3: init at 0.1.12
Date: Tue, 23 Feb 2021 08:34:02 +0000
Message-ID: <114049.rc580848456@nixpkgs.nixlore.dev>
In-Reply-To: <114049.r596092220@nixpkgs.nixlore.dev>
References: <114049@nixpkgs.nixlore.dev> <114049.r596092220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114049#discussion_r580848456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fiblary3/default.nix b/pkgs/development/python-modules/fiblary3/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    requests
> +    six
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/pbalogh77/fiblary";
> +    license = licenses.asl20;
> +    description = "Fibaro Home Center API Python Library";

```suggestion
    description = "Fibaro Home Center API Python Library";
    homepage = "https://github.com/pbalogh77/fiblary";
    license = licenses.asl20;
```

this is a more standard ordering used by many packages but tbh it does not matter.
