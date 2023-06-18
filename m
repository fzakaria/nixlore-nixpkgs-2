From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: init at 0.0.6.1+2023-06-18
Date: Sun, 18 Jun 2023 08:35:52 +0000
Message-ID: <237664.rc1233229027@nixpkgs.nixlore.dev>
In-Reply-To: <237664.patch.0998d4e4e26e@nixpkgs.nixlore.dev>
References: <237664@nixpkgs.nixlore.dev> <237664.patch.0998d4e4e26e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237664#discussion_r1233229027
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    rev = "fe44ac3a06cffa56c220688821c8e8eb1cad69b7";
> +    hash = "sha256-A8wDv4j48fCdL6Rba2LP6FGIRf7gCa9eK7j7QfUHTsk=";
> +  };
> +
> +  cargoHash = "sha256-laqVqe+4xtz28+Hwh0CVoRyG1Uxxx4Sz67Yy1FOJQcI=";
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook

I am curious why this is necessary. Does the source code includes some binaries?
