From: "olafklingt" <olafklingt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 15 Sep 2022 15:02:52 +0000
Message-ID: <176557.rc972106711@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r972106711
X-GitHub-Login: olafklingt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -21,10 +21,13 @@ import ./make-test-python.nix {
>  }
>  ```
>  
> -The attribute `testScript` is a bit of Python code that executes the
> +We refer to the whole test above as a test module, whereas the values
> +in [`nodes.<name>`](#opt-nodes) are NixOS modules themselves.

I think it makes more sense to not use the term "NixOS module" but "NixOS configuration" because NixOS configurations (as they are first seen by users in the `configuration.nix` are a more specific type of function than modules, they just make use of the module convention.
