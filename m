From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus: 1.5.24 -> 1.5.26
Date: Mon, 14 Mar 2022 15:32:56 +0000
Message-ID: <164105.rc826083685@nixpkgs.nixlore.dev>
In-Reply-To: <164105.patch.44564fc39c8a@nixpkgs.nixlore.dev>
References: <164105@nixpkgs.nixlore.dev> <164105.patch.44564fc39c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164105#discussion_r826083685
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/fix-paths.patch b/pkgs/tools/inputmethods/ibus/fix-paths.patch
> @@ -34,12 +38,16 @@
>   	fi
>   
>   EXTRA_DIST = \
> +diff --git a/setup/ibus-setup.in b/setup/ibus-setup.in

Could this be upstreamed as well?
