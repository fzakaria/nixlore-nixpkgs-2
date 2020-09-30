From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Wed, 30 Sep 2020 08:05:59 +0000
Message-ID: <98734.rc497319142@nixpkgs.nixlore.dev>
In-Reply-To: <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r497319142
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/zerobin/default.nix b/pkgs/applications/networking/zerobin/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # See https://github.com/NixOS/nixpkgs/pull/98734#discussion_r495823510
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "A client side encrypted pastebin";
> +    homepage = "https://0bin.net/";
> +    license = licenses.wtfpl;
> +  };

🤔 My understanding is that all Nix packages are expected to have a maintainer, but the zerobin package was already without one. I'm not sure how the policy is applied in everyday practice, so I'll leave it to other reviewers.
