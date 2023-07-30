From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] espup: init at 0.4.1
Date: Sun, 30 Jul 2023 20:55:11 +0000
Message-ID: <246087.rc1278617817@nixpkgs.nixlore.dev>
In-Reply-To: <246087.patch.79e370f220bf@nixpkgs.nixlore.dev>
References: <246087@nixpkgs.nixlore.dev> <246087.patch.79e370f220bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246087#discussion_r1278617817
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/espup/default.nix b/pkgs/development/tools/espup/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  buildInputs = [
> +    openssl
> +  ];
> +
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +  checkFlags = [

Keep it consistent with the rest of the file, add an empty line here.
```suggestion

  checkFlags = [
```
