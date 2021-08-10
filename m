From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fnm: init at 1.26.0
Date: Tue, 10 Aug 2021 13:55:14 +0000
Message-ID: <130788.rc686043501@nixpkgs.nixlore.dev>
In-Reply-To: <130788.patch.5f88a593af19@nixpkgs.nixlore.dev>
References: <130788@nixpkgs.nixlore.dev> <130788.patch.5f88a593af19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130788#discussion_r686043501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fnm/default.nix b/pkgs/development/tools/fnm/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      --fish <($out/bin/fnm completions --shell fish) \
> +      --zsh <($out/bin/fnm completions --shell zsh)
> +  '';
> +
> +  meta = with lib; {
> +    description = "Fast and simple Node.js version manager";
> +    homepage = "https://github.com/Schniz/fnm";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = licenses.gpl3Only;
```
