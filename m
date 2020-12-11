From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Fri, 11 Dec 2020 22:18:26 +0000
Message-ID: <104712.rc541355622@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc541207133@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc541207133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r541355622
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/dirbuster.nix b/pkgs/tools/security/wordlists/dirbuster.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://sourceforge.net/projects/dirbuster/";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ pamplemousse ];
> +  };
> +}

no, `postFetch`

it's special to fetchurl, which is used by fetchzip and fetchFromGit{Hub,Lab}
