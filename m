From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samrewritten: init at unstable-2023-05-23
Date: Sat, 23 Sep 2023 15:32:31 +0000
Message-ID: <256457.rc1335030780@nixpkgs.nixlore.dev>
In-Reply-To: <256457.patch.ac9413a5cf5b@nixpkgs.nixlore.dev>
References: <256457@nixpkgs.nixlore.dev> <256457.patch.ac9413a5cf5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256457#discussion_r1335030780
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/samrewritten/package.nix b/pkgs/by-name/sa/samrewritten/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    curl.dev
> +    gtkmm3.dev
> +    glibmm.dev
> +    gnutls
> +    yajl
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

I think `unstableGitUpdater` would be more adequate 
```suggestion
  passthru.updateScript = unstableGitUpdater { };
```
