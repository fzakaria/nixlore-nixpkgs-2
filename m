From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Mon, 08 Mar 2021 23:53:25 +0000
Message-ID: <104712.rc589836290@nixpkgs.nixlore.dev>
In-Reply-To: <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r589836290
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/default.nix b/pkgs/tools/security/wordlists/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +        __EOF__
> +        chmod +x $out/bin/wordlists_path
> +      '';
> +
> +      passthru = {
> +        inherit withLists;
> +        pkgs = scopedWordlists;
> +      };

After/when https://github.com/NixOS/nixpkgs/pull/104712/files#r589834021 is applied, then this bunch of `passthru` can be removed.
