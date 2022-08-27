From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] magnifier: init (and new maintainer)
Date: Sat, 27 Aug 2022 15:58:34 +0000
Message-ID: <188449.rc956597162@nixpkgs.nixlore.dev>
In-Reply-To: <188449.rc956581200@nixpkgs.nixlore.dev>
References: <188449@nixpkgs.nixlore.dev> <188449.rc956581200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188449#discussion_r956597162
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/magnifier/default.nix b/pkgs/tools/security/magnifier/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  cmakeFlags = [
> +    "-DMAGNIFIER_ENABLE_INSTALL=ON"
> +    # UI mode depends on https://github.com/lifting-bits/rellic which is not packaged in nixpkgs yet
> +    "-DMAGNIFIER_ENABLE_UI=OFF"
> +    "-DUSE_SYSTEM_DEPENDENCIES=ON"
> +  ];
> +
> +  mainProgram = "repl";

applied
