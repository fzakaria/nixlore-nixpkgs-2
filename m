From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-drawer: 0.1.11 -> 0.2.8
Date: Thu, 10 Mar 2022 17:15:08 +0000
Message-ID: <155123.rc823961547@nixpkgs.nixlore.dev>
In-Reply-To: <155123.patch.5f531579af58@nixpkgs.nixlore.dev>
References: <155123@nixpkgs.nixlore.dev> <155123.patch.5f531579af58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155123#discussion_r823961547
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-drawer/default.nix b/pkgs/applications/misc/nwg-drawer/default.nix
> @@ -1,29 +1,43 @@
> [...]
> -    sha256 = "sha256-aUn9zvlNUuvm7Uo0wyzbkSLXfUDcKn1uxAu3pVwq0FA=";
> +    sha256 = "sha256-YhCMOktfsSb7GrKA8reZb+QHcNS/Lpd0hCaPqnWvL7w=";
>    };
>  
> -  vendorSha256 = "sha256-HyrjquJ91ddkyS8JijHd9HjtfwSQykXCufa2wzl8RNk=";
> +  vendorSha256 = "sha256-Twipdrt3XZVrzJvElEGbKaJRMnop8fIFMFnriPTSS14=";
> +
> +  buildInputs = [ cairo gobject-introspection gtk3 gtk3 gtk-layer-shell ];

```suggestion
  buildInputs = [ cairo gobject-introspection gtk3 gtk-layer-shell ];
```

You have repeated `gtk3` twice ^^
