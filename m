From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 2022.10.14.1 -> 2022.11.14
Date: Fri, 02 Dec 2022 20:31:09 +0000
Message-ID: <202265.rc1038509442@nixpkgs.nixlore.dev>
In-Reply-To: <202265.patch.d6fe5fdad27c@nixpkgs.nixlore.dev>
References: <202265@nixpkgs.nixlore.dev> <202265.patch.d6fe5fdad27c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202265#discussion_r1038509442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vkbasalt-cli/default.nix b/pkgs/tools/graphics/vkbasalt-cli/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  pythonImportsCheck = [ "vkbasalt.lib" ];
> +
> +  meta = with lib; {
> +    description = "Command-line utility for vkBasalt";
> +    homepage = "https://gitlab.com/TheEvilSkeleton/vkbasalt-cli";
> +    license = licenses.lgpl3Only;
> +    maintainers = with maintainers; [  ];

This must be set
