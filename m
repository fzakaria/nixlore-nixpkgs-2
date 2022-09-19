From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svg2pdf: init at 0.4.0
Date: Mon, 19 Sep 2022 13:15:34 +0000
Message-ID: <191914.rc974234904@nixpkgs.nixlore.dev>
In-Reply-To: <191914.patch.152aad4f85c9@nixpkgs.nixlore.dev>
References: <191914@nixpkgs.nixlore.dev> <191914.patch.152aad4f85c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191914#discussion_r974234904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/svg2pdf/default.nix b/pkgs/tools/graphics/svg2pdf/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "typst";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "uXsoLH9BWJl5RlBgdS3mAqvpTtHtPu1jhiyljCPuDyw=";
> +  };
> +

```suggestion

  postPatch = ''
    ln -s ${./Cargo.lock} Cargo.lock
  '';

```
