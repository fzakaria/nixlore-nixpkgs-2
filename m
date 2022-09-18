From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hmm: Adds h-m-m.
Date: Sun, 18 Sep 2022 21:44:22 +0000
Message-ID: <191826.rc973779255@nixpkgs.nixlore.dev>
In-Reply-To: <191826.patch.a8f7d03344bd@nixpkgs.nixlore.dev>
References: <191826@nixpkgs.nixlore.dev> <191826.patch.a8f7d03344bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191826#discussion_r973779255
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/hmm/default.nix b/pkgs/applications/editors/hmm/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +        ncurses
> +        coreutils
> +        xclip
> +      ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "h-m-m is a simple, fast, keyboard-centric terminal-based tool for working with mind maps.";

This is not to be nit-picky, but it's the type of stuff people with commit access are gonna mention
> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does.
https://nixos.org/manual/nixpkgs/stable/#var-meta-description
```suggestion
    description = "A simple, fast, keyboard-centric terminal-based tool for working with mind maps";
```
