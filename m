From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microdnf: init at 3.6.0, libdnf: init at 0.55.2
Date: Tue, 22 Dec 2020 23:36:19 +0000
Message-ID: <107348.rc547557917@nixpkgs.nixlore.dev>
In-Reply-To: <107348.patch.dd5ffa7b94a1@nixpkgs.nixlore.dev>
References: <107348@nixpkgs.nixlore.dev> <107348.patch.dd5ffa7b94a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107348#discussion_r547557917
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/libdnf/default.nix b/pkgs/tools/package-management/libdnf/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    rev = version;
> +    sha256 = "0hiydwfa90nsrqk5ffa6ks1g73wnsgjgq7z7gwq9jj76a7gpfbfq";
> +  };
> +
> +  buildInputs = [
> +    cmake
> +    gettext
> +    pkg-config

Well these three should be in `nativeBuildInputs` since they are programs executed at build time.
