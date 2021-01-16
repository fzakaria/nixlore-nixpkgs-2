From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lima: init at 0.5
Date: Sat, 16 Jan 2021 10:09:50 +0000
Message-ID: <109506.rc558835391@nixpkgs.nixlore.dev>
In-Reply-To: <109506.patch.0db34188383f@nixpkgs.nixlore.dev>
References: <109506@nixpkgs.nixlore.dev> <109506.patch.0db34188383f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109506#discussion_r558835391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lima/default.nix b/pkgs/development/python-modules/lima/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  version = "0.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0qqj0053r77ppkcyyk2fhpaxjzsl1h98nf9clpny6cs66sdl241v";
> +  };
> +
> +  checkInputs = [ pytest ];

```suggestion
  checkInputs = [ pytestCheckHook ];
```
