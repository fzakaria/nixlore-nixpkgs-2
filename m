From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 3.0.3 -> 3.1.3
Date: Sun, 21 Feb 2021 02:21:45 +0000
Message-ID: <113731.c782783365@nixpkgs.nixlore.dev>
In-Reply-To: <113731@nixpkgs.nixlore.dev>
References: <113731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113731#issuecomment-782783365
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 113731` at [b05de21](https://github.com/NixOS/nixpkgs/commit/b05de21d42724ebb30b17bcaf1190170f2906dea) run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package built:
> 2 suggestions:
> Result of `nixpkgs-review pr 113731` at [b05de21](https://github.com/NixOS/nixpkgs/commit/b05de21d42724ebb30b17bcaf1190170f2906dea) run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package built:
> 2 suggestions:
> * warning: [missing-patch-comment](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md)
>   Please add a comment on the line above, explaining the purpose of this patch.
>   Near pkgs/applications/networking/nextcloud-client/default.nix:33:5:
>   ```
>      |
>   33 |     ./0001-Explicitly-copy-dbus-files-into-the-store-dir.patch
>      |     ^
>   ```
> * warning: [unclear-gpl](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md)
>   `gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.
>   Near pkgs/applications/networking/nextcloud-client/default.nix:69:5:
>   ```
>      |
>   69 |     license = licenses.gpl2;
>      |     ^
>   ```

Good bot! I will review it.
