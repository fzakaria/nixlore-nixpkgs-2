From: "TheEvilSkeleton" <TheEvilSkeleton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 2022.10.14.1 -> 2022.11.14
Date: Sat, 03 Dec 2022 02:27:48 +0000
Message-ID: <202265.rc1038666135@nixpkgs.nixlore.dev>
In-Reply-To: <202265.patch.d6fe5fdad27c@nixpkgs.nixlore.dev>
References: <202265@nixpkgs.nixlore.dev> <202265.patch.d6fe5fdad27c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202265#discussion_r1038666135
X-GitHub-Login: TheEvilSkeleton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vkbasalt-cli/default.nix b/pkgs/tools/graphics/vkbasalt-cli/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [ "vkbasalt.lib" ];
> +
> +  meta = with lib; {
> +    description = "Command-line utility for vkBasalt";
> +    homepage = "https://gitlab.com/TheEvilSkeleton/vkbasalt-cli";
> +    license = licenses.lgpl3Only;

Forgive me for not answering nix, but JFYI vkbasalt-cli is licensed under LGPLv3-only (library) and GPLv3-only (CLI).
