From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 28 Jul 2022 22:18:08 +0000
Message-ID: <176557.rc932722111@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r932722111
X-GitHub-Login: fricklerhandwerk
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
> +in [`nodes.<name>`](#opt-nodes) are NixOS modules. (A NixOS configuration is a module.)

```suggestion
We refer to the whole test above as a test module, whereas the values
in [`nodes.<name>`](#opt-nodes) are NixOS modules themselves.
```
This should just link to a section that defines modules, once we have it. For now let's assume readers know what a NixOS module is, so we don't have to change this bit later.
