From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtg-tools: init at 3.12.1
Date: Tue, 02 Apr 2024 18:08:06 +0000
Message-ID: <230394.rc1548345825@nixpkgs.nixlore.dev>
In-Reply-To: <230394.rc1546428814@nixpkgs.nixlore.dev>
References: <230394@nixpkgs.nixlore.dev> <230394.rc1546428814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230394#discussion_r1548345825
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtg-tools/package.nix b/pkgs/by-name/rt/rtg-tools/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-fMrrjrgaGxBVxn6qMq2g0oFv6qtfhZcQlkvv1E9Os6Y=";
> +  };
> +
> +  nativeBuildInputs = [
> +    ant
> +    jdk
> +    git

Not a big problem. Just leave git there to make it happy.
