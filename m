From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortune-kind: init at 0.1.3
Date: Mon, 09 Oct 2023 19:32:33 +0000
Message-ID: <260020.rc1350726073@nixpkgs.nixlore.dev>
In-Reply-To: <260020.patch.fa9985b9daad@nixpkgs.nixlore.dev>
References: <260020@nixpkgs.nixlore.dev> <260020.patch.fa9985b9daad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260020#discussion_r1350726073
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fortune-kind/package.nix b/pkgs/by-name/fo/fortune-kind/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +      receive from the program read more like cryptic inside jokes, or at the
> +      very worst, locker-room banter. One of the major goals of fortune-kind is
> +      defining and applying a somewhat more rigorous moderation and editing
> +      process to the fortune adoption workflow.
> +    '';
> +    homepage = "https://github.com/cafkafk/fortune-kind";
> +    changelog = "https://github.com/cafkafk/fortune-kind/releases/tag/v${version}";
> +    license = licenses.gpl3;

gpl3 identifier is deprecated, either use gpl3Plus or gpl3Only
