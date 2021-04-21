From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.tern: init at 2.5.0
Date: Wed, 21 Apr 2021 06:37:27 +0000
Message-ID: <119995.rc617239616@nixpkgs.nixlore.dev>
In-Reply-To: <119995.patch.6ff25094a0ba@nixpkgs.nixlore.dev>
References: <119995@nixpkgs.nixlore.dev> <119995.patch.6ff25094a0ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119995#discussion_r617239616
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tern/default.nix b/pkgs/development/python-modules/tern/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    regex
> +    GitPython
> +    prettytable
> +    idna
> +  ];
> +
> +  meta = with lib; {
> +    description = "A software composition analysis tool and Python library that generates a Software Bill of Materials for container images and Dockerfiles.";

```suggestion
    description = "A software composition analysis tool and Python library that generates a Software Bill of Materials for container images and Dockerfiles";
```

see https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
