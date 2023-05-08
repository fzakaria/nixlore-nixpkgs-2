From: "2gn" <2gn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayback: init at 0.19.1
Date: Mon, 08 May 2023 09:46:31 +0000
Message-ID: <228935.rc1187250817@nixpkgs.nixlore.dev>
In-Reply-To: <228935.rc1186929381@nixpkgs.nixlore.dev>
References: <228935@nixpkgs.nixlore.dev> <228935.rc1186929381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228935#discussion_r1187250817
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wayback/default.nix b/pkgs/tools/misc/wayback/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-TC4uwJswpD5oKqF/rpXqU/h+k0jErwhguT/LkdBA83Y=";
> +
> +  doCheck = false;
> +
> +  buildInputs = [
> +    google-chrome

I was testing build on linux and forgot to switch it back. Sorry for bothering you.
