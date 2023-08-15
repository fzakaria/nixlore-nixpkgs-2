From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-sign: init at unstable-2022-08-08
Date: Tue, 15 Aug 2023 21:20:06 +0000
Message-ID: <248478.rc1295126391@nixpkgs.nixlore.dev>
In-Reply-To: <248478.rc1294859524@nixpkgs.nixlore.dev>
References: <248478@nixpkgs.nixlore.dev> <248478.rc1294859524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248478#discussion_r1295126391
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pdf-sign/default.nix b/pkgs/tools/graphics/pdf-sign/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp pdf-sign pdf-create-empty $out/bin
> +    patchShebangs $out/bin
> +  '';
> +
> +  meta = {

I try to keep my attributes in a logical order, which might not be alphabetical.
I could put `description` to be first, sure, but having `maintainers` not be last is a bit weird IMO
