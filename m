From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.amarna: init at 0.1.2
Date: Fri, 12 Aug 2022 20:52:20 +0000
Message-ID: <186305.rc944847232@nixpkgs.nixlore.dev>
In-Reply-To: <186305.patch.f9d47f6c6bc9@nixpkgs.nixlore.dev>
References: <186305@nixpkgs.nixlore.dev> <186305.patch.f9d47f6c6bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186305#discussion_r944847232
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amarna/default.nix b/pkgs/development/python-modules/amarna/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "sha256-ohR6VJFIvUCMkppqdCV/kJwEmh1fP0QhfQfNu3RoMeU=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    lark
> +    pydot
> +  ];
> +

```suggestion
  checkInputs = [ pytestCheckHook ];
```
