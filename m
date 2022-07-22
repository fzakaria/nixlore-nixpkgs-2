From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.adafruit-nrfutil: init at 0.5.3.post17
Date: Fri, 22 Jul 2022 14:19:21 +0000
Message-ID: <178558.rc927700430@nixpkgs.nixlore.dev>
In-Reply-To: <178558.patch.057f09bd385e@nixpkgs.nixlore.dev>
References: <178558@nixpkgs.nixlore.dev> <178558.patch.057f09bd385e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178558#discussion_r927700430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adafruit-nrfutil/default.nix b/pkgs/development/python-modules/adafruit-nrfutil/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    behave
> +    nose
> +  ];
> +
> +  postPatch = ''

```suggestion
  preCheck = ''
```
