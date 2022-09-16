From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Fri, 16 Sep 2022 18:00:29 +0000
Message-ID: <191532.rc973271564@nixpkgs.nixlore.dev>
In-Reply-To: <191532.rc973271217@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.rc973271217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973271564
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/common.nix b/pkgs/applications/misc/tandoor-recipes/common.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = version;
> +    sha256 = srcSha256;
> +  };
> +
> +
> +  meta = with lib; {
> +    homepage = "https://tandoor.dev/";
> +    license = licenses.agpl3Only; # FIXME: sure about that?

@vabene1111 is this correct at the moment?
