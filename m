From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rm-improved: init at 0.13.0
Date: Mon, 19 Jul 2021 14:06:30 +0000
Message-ID: <130641.rc672329830@nixpkgs.nixlore.dev>
In-Reply-To: <130641.patch.0b39735cdddc@nixpkgs.nixlore.dev>
References: <130641@nixpkgs.nixlore.dev> <130641.patch.0b39735cdddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130641#discussion_r672329830
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rm-improved/default.nix b/pkgs/applications/misc/rm-improved/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "rip is a command-line deletion tool focused on safety, ergonomics, and performance";
> +    longDescription = "rip is a command-line deletion tool focused on safety, ergonomics, and performance. It favors a simple interface, and does not implement the xdg-trash spec or attempt to achieve the same goals.";
> +    homepage = "https://github.com/nivekuil/rip";
> +    maintainers = with maintainers; [ nils-degroot ];
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
ambiguity is deprecated in this case. Per cargo metadata, that codebase is "or any later version".
