From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyenv: init at 2.3.21
Date: Wed, 28 Jun 2023 03:28:21 +0000
Message-ID: <239499.rc1244621287@nixpkgs.nixlore.dev>
In-Reply-To: <239499.patch.082e33ccdea0@nixpkgs.nixlore.dev>
References: <239499@nixpkgs.nixlore.dev> <239499.patch.082e33ccdea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239499#discussion_r1244621287
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyenv/default.nix b/pkgs/development/tools/pyenv/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Simple Python version management";
> +    homepage = "https://github.com/pyenv/pyenv";
> +    changelog = "https://github.com/pyenv/pyenv/blob/master/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/pyenv/pyenv/blob/${src.rev}/CHANGELOG.md";
```
