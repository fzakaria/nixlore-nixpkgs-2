From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djhtml: init at 3.0.5
Date: Fri, 24 Mar 2023 09:19:09 +0000
Message-ID: <221007.rc1147304731@nixpkgs.nixlore.dev>
In-Reply-To: <221007.patch.89fea7c828c7@nixpkgs.nixlore.dev>
References: <221007@nixpkgs.nixlore.dev> <221007.patch.89fea7c828c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221007#discussion_r1147304731
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/djhtml/default.nix b/pkgs/development/tools/djhtml/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rtts";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-m13lw1x+URAYuDc0gXRIxfRnd6kQxeAuLDqYXeOgQE0=";
> +  };
> +
> +

extra line
