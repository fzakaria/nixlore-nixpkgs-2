From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-caller: init at 2.2.3
Date: Tue, 18 May 2021 01:15:28 +0000
Message-ID: <121471.rc633963770@nixpkgs.nixlore.dev>
In-Reply-To: <121471.patch.51ba5aa59048@nixpkgs.nixlore.dev>
References: <121471@nixpkgs.nixlore.dev> <121471.patch.51ba5aa59048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121471#discussion_r633963770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/proton-caller/default.nix b/pkgs/misc/emulators/proton-caller/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Run Windows programs with Proton";
> +    changelog = "https://github.com/caverym/proton-caller/releases/tag/${version}";
> +    homepage = "https://github.com/caverym/proton-caller";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ "kho-dialga" ];

```suggestion
    maintainers = with maintainers; [ kho-dialga ];
```

Please add yourself as a maintainer by adding an alphabetically sorted entry to `maintainers/maintainer-list.nix` and commit this change into a separate commit with the message ``maintainers: add NAME``.
