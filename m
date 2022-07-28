From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 28 Jul 2022 22:16:21 +0000
Message-ID: <176557.rc932721290@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r932721290
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -1,9 +1,9 @@
>  # Writing Tests {#sec-writing-nixos-tests}
>  
> -A NixOS test is a Nix expression that has the following structure:
> +A NixOS test is a Nix module that has the following structure:

```suggestion
A NixOS test is a NixOS module that has the following structure:
```

Oh boy, I just realized the NixOS manual _still_ does not have a proper definition of modules. The good one we have is [NixOS Wiki - Module](https://nixos.wiki/wiki/Module).
