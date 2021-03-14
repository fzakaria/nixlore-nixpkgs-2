From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New tools
Date: Sun, 14 Mar 2021 10:54:47 +0000
Message-ID: <116283.rc593880861@nixpkgs.nixlore.dev>
In-Reply-To: <116283.patch.f0446d161f26@nixpkgs.nixlore.dev>
References: <116283@nixpkgs.nixlore.dev> <116283.patch.f0446d161f26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116283#discussion_r593880861
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/xml/xmldiff/default.nix b/pkgs/tools/text/xml/xmldiff/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Shoobx";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-xqudHYfwOce2C0pcFzId0JDIIC6R5bllmVKsH+CvTdE=";
> +  };
> +
> +  buildInputs = [

same here
