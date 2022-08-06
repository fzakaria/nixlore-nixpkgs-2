From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davtest: init at 1.0
Date: Sat, 06 Aug 2022 17:56:39 +0000
Message-ID: <185024.rc939556462@nixpkgs.nixlore.dev>
In-Reply-To: <185024.patch.7dcae0f5f2f3@nixpkgs.nixlore.dev>
References: <185024@nixpkgs.nixlore.dev> <185024.patch.7dcae0f5f2f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185024#discussion_r939556462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/davtest/default.nix b/pkgs/tools/security/davtest/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    mkdir -p $out/share/davtest
> +    cp -r backdoors/ tests/ $out/share/davtest/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tests WebDAV enabled servers by uploading test executable files, and then (optionally) uploading files which allow for command execution or other actions directly on the target";

```suggestion
    description = "Tests WebDAV servers by uploading test files, and then optionally testing for command execution or other actions directly on the target";
```
description is a bit long and I tried to shorten it. We can write the full text into longDescription
