From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.django-shortuuidfield: init at 0.1.3
Date: Sun, 16 Apr 2023 00:49:45 +0000
Message-ID: <225789.rc1167673527@nixpkgs.nixlore.dev>
In-Reply-To: <225789.patch.970fcb4aa147@nixpkgs.nixlore.dev>
References: <225789@nixpkgs.nixlore.dev> <225789.patch.970fcb4aa147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225789#discussion_r1167673527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-shortuuidfield/default.nix b/pkgs/development/python-modules/django-shortuuidfield/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-opLA/lU4q+lHsTHiuRTt2axEr8xqQOrscUSOYjGj7wA=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    django
> +    shortuuid
> +    six
> +  ];

```suggestion
  ];

  # no tests
  doCheck = false;
```
