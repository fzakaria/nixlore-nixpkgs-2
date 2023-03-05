From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: init at 3.9.10
Date: Sun, 05 Mar 2023 17:49:43 +0000
Message-ID: <187303.rc1125707279@nixpkgs.nixlore.dev>
In-Reply-To: <187303.rc1125683617@nixpkgs.nixlore.dev>
References: <187303@nixpkgs.nixlore.dev> <187303.rc1125683617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187303#discussion_r1125707279
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/displaycal/default.nix b/pkgs/applications/graphics/displaycal/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    wrapGAppsHook
> +    gtk3
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

Odd, I cannot reproduce the issue myself with manual evals either. Could you try `nixpkgs-review pr 218309`? It should fail after the git merge command.
