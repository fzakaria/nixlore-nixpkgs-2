From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unrar-wrapper: init at 1.0.0
Date: Tue, 09 Nov 2021 18:20:34 +0000
Message-ID: <145229.rc745889073@nixpkgs.nixlore.dev>
In-Reply-To: <145229.patch.710974d80105@nixpkgs.nixlore.dev>
References: <145229@nixpkgs.nixlore.dev> <145229.patch.710974d80105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145229#discussion_r745889073
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/unrar-wrapper/default.nix b/pkgs/tools/archivers/unrar-wrapper/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rm -rf $out/nix-support/propagated-build-inputs
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/openSUSE/unrar_wrapper";
> +    description = "Backwards compatibility between unar and unrar";
> +    longDescription = ''
> +      unrar_wrapper is a wrapper python script that transforms the basic UnRAR commands to unar and lsar calls in order to provide a backwards compatibility.

```suggestion
      unrar_wrapper is a wrapper python script that transforms the basic UnRAR commands
      to unar and lsar calls in order to provide a backwards compatibility.
```
