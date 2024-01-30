From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Tue, 30 Jan 2024 01:06:12 +0000
Message-ID: <251687.rc1470446929@nixpkgs.nixlore.dev>
In-Reply-To: <251687.patch.5f020a4166ea@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.patch.5f020a4166ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1470446929
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  '';
> +
> +  passthru.tests.cryptpad = nixosTests.cryptpad;
> +
> +  meta = {
> +    description = "Collaborative office suite, end-to-end encrypted and open-source.";
> +    homepage = "https://cryptpad.org/";
> +    license = lib.licenses.agpl3Only;

```suggestion
    license = lib.licenses.agpl3Plus;
```

https://github.com/cryptpad/cryptpad/blob/main/package.json#L5
