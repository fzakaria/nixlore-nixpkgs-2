From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beauties: init at 0.0.14
Date: Tue, 29 Dec 2020 03:58:24 +0000
Message-ID: <97476.rc549559434@nixpkgs.nixlore.dev>
In-Reply-To: <97476.r559370149@nixpkgs.nixlore.dev>
References: <97476@nixpkgs.nixlore.dev> <97476.r559370149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97476#discussion_r549559434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/beauties/default.nix b/pkgs/servers/web-apps/beauties/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "1rzi4x8ik4fiwmwfff2pqsb7nsvjncwbrikqnzzqi9dv4jwraymh";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Essential personal Internet services (pastebin, file upload, etc.)";
> +    homepage = "https://github.com/dsx/beauties";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [];

Please add yourself as a maintainer.
