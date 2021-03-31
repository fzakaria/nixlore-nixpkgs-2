From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcat: init at 1.2.0
Date: Wed, 31 Mar 2021 13:15:01 +0000
Message-ID: <118142.rc604886051@nixpkgs.nixlore.dev>
In-Reply-To: <118142.patch.42cbdb8e7afa@nixpkgs.nixlore.dev>
References: <118142@nixpkgs.nixlore.dev> <118142.patch.42cbdb8e7afa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118142#discussion_r604886051
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/xcat/default.nix b/pkgs/tools/security/xcat/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "orf";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1y809dhfxb6ddzn519ci5cd0yrhl6s2p1xk9nfbi8wk5djzqlldw";
> +  };
> +
> +  nativeBuildInputs = with python3.pkgs; [
> +    poetry

same
