From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hunter: init at 1.3.5
Date: Thu, 22 Apr 2021 00:28:02 +0000
Message-ID: <120084.rc617980540@nixpkgs.nixlore.dev>
In-Reply-To: <120084.patch.c14752e34573@nixpkgs.nixlore.dev>
References: <120084@nixpkgs.nixlore.dev> <120084.patch.c14752e34573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120084#discussion_r617980540
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hunter/default.nix b/pkgs/applications/misc/hunter/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  cargoSha256 = "sha256-9DvEuT7Ht0p9vvlQqT/pKL2XuIkJNVAA3KSD+D0Ap38=";
> +
> +  meta = with lib; {
> +    description = "The fastest file manager in the galaxy!";
> +    homepage = "https://github.com/rabite0/hunter";
> +    license = licenses.wtfpl;
> +    maintainers = with maintainers; [ fufexan ];
> +    platforms = platforms.unix;

```suggestion
```

set by buildRustPackage to the correct subset of unix.
