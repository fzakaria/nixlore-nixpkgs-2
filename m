From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmpreaper: init at 1.6.17
Date: Mon, 27 Mar 2023 22:28:53 +0000
Message-ID: <223440.rc1149848050@nixpkgs.nixlore.dev>
In-Reply-To: <223440.patch.0980b86854dd@nixpkgs.nixlore.dev>
References: <223440@nixpkgs.nixlore.dev> <223440.patch.0980b86854dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223440#discussion_r1149848050
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    sha256 = "1ca94d156eb68160ec9b6ed8b97d70fbee996de21437f0cf7d0c3b46709fecbc";
> +  };
> +
> +  meta = {
> +    platforms = [ "x86_64-darwin" "aarch64-darwin" ];
> +    homepage = "https://packages.debian.org/sid/tmpreaper";
> +    description = "Clean up files in directories based on their age";
> +    license = "GPL-2.0-only";

please use `lib.licenses` instead of identifier strings.
