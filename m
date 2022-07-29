From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Fri, 29 Jul 2022 07:05:38 +0000
Message-ID: <176557.rc932931292@nixpkgs.nixlore.dev>
In-Reply-To: <176557.rc932721290@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.rc932721290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r932931292
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -1,9 +1,9 @@
>  # Writing Tests {#sec-writing-nixos-tests}
>  
> -A NixOS test is a Nix expression that has the following structure:
> +A NixOS test is a Nix module that has the following structure:

I don't think we should call a module a NixOS module if it doesn't mix with actual NixOS modules. Calling it a "Nix module" (like I did) is also wrong. I'll use just "module".
