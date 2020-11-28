From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vsh: init at 0.7.2
Date: Sat, 28 Nov 2020 20:46:02 +0000
Message-ID: <99565.rc532104809@nixpkgs.nixlore.dev>
In-Reply-To: <99565.patch.f37c654c8fc2@nixpkgs.nixlore.dev>
References: <99565@nixpkgs.nixlore.dev> <99565.patch.f37c654c8fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99565#discussion_r532104809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vsh/default.nix b/pkgs/tools/misc/vsh/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  # make sure version gets set at compile time
> +  buildPhase = ''
> +    go install -ldflags "-X main.vshVersion=v${version}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "HashiCorp Vault interactive shell";
> +    homepage = https://github.com/fishi0x01/vsh;

```suggestion
    homepage = "https://github.com/fishi0x01/vsh";
```
